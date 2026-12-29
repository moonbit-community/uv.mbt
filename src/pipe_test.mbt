// Copyright 2026 International Digital Economy Academy
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

///|
test "Pipe::connect" {
  let path : Bytes = if @uv.os_uname().sysname() is b"Windows_NT" {
    b"\\\\?\\pipe\\uv-mbt-test-pipe-connect.sock"
  } else {
    b"/tmp/uv-mbt-test-pipe-connect.sock"
  }
  let uv = @uv.Loop::new()
  let server = {
    errdefer uv.close()
    @uv.Pipe::new(uv, ipc=false)
  }
  {
    errdefer {
      server.close(() => ())
      uv.close()
    }
    server.bind(path, @uv.PipeBindFlags::new(truncate=true))
  }
  let errors : Array[Error] = []
  server.listen(
    128,
    server => {
      try {
        let client = @uv.Pipe::new(server.loop_(), ipc=false)
        {
          errdefer client.close(() => ())
          @uv.accept(server, client)
        }
        client.read_start(
          (_, _) => Bytes::make(1024, 0),
          (_, nread, bytes) => {
            try
              client.write([bytes[:nread]], () => (), error => {
                errors.push(error)
              })
              |> ignore()
            catch {
              error => errors.push(error)
            }
            client.read_stop() catch {
              error => errors.push(error)
            }
            client.close(() => ())
          },
          (_, error) => errors.push(error),
        )
      } catch {
        error => errors.push(error)
      }
    },
    (_, error) => errors.push(error),
  )
  let client = {
    errdefer {
      server.close(() => ())
      uv.close()
    }
    @uv.Pipe::new(uv, ipc=false)
  }
  client.connect(
    path,
    () => {
      try
        client.write(
          [b"Hello, world!"],
          () => {
            client.read_start(
              (_, _) => Bytes::make(1024, 0),
              (_, nread, bytes) => {
                let received = bytes[:nread]
                json_inspect(received.to_owned(), content="Hello, world!") catch {
                  error => errors.push(error)
                }
                client.read_stop() catch {
                  error => errors.push(error)
                }
                client.close(() => server.close(() => ()))
              },
              (_, error) => errors.push(error),
            ) catch {
              error => errors.push(error)
            }
          },
          error => errors.push(error),
        )
        |> ignore()
      catch {
        error => errors.push(error)
      }
    },
    error => errors.push(error),
  )
  |> ignore()
  uv.run(Default)
  uv.close()
  for error in errors {
    raise error
  }
}

///|
test "Pipe::chmod" {
  if @uv.os_uname().sysname() is b"Windows_NT" {
    return
  }
  let path : Bytes = b"/tmp/uv-mbt-test-pipe-chmod.sock"
  let uv = @uv.Loop::new()
  defer (uv.close() catch { _ => () })
  defer (uv.fs_unlink_sync(path) catch { _ => () })
  let server = {
    errdefer uv.close()
    @uv.Pipe::new(uv, ipc=false)
  }
  {
    errdefer {
      server.close(() => ())
      uv.close()
    }
    server.bind(path, @uv.PipeBindFlags::new(truncate=true))
  }
  let stat = uv.fs_stat_sync(path)
  json_inspect(stat.mode().to_string(radix=8), content="140755")
  server.chmod(Writable)
  let stat = uv.fs_stat_sync(path)
  json_inspect(stat.mode().to_string(radix=8), content="140222")
  server.chmod(Readable)
  let stat = uv.fs_stat_sync(path)
  json_inspect(stat.mode().to_string(radix=8), content="140444")
  server.chmod(ReadWrite)
  let stat = uv.fs_stat_sync(path)
  json_inspect(stat.mode().to_string(radix=8), content="140666")
  server.close(() => ())
  uv.run(Default)
}
