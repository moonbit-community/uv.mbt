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
type Signal

///|
extern "c" fn uv_signal_make() -> Signal = "moonbit_uv_signal_make"

///|
#owned(uv, signal)
extern "c" fn uv_signal_init(uv : Loop, signal : Signal) -> Int32 = "moonbit_uv_signal_init"

///|
pub fn Signal::new(self : Loop) -> Signal raise Errno {
  let signal = uv_signal_make()
  let status = uv_signal_init(self, signal)
  if status < 0 {
    raise Errno::of_int(status)
  }
  signal
}

///|
#owned(signal)
extern "c" fn uv_signal_start(
  signal : Signal,
  cb : (Signal, Int32) -> Unit,
  signum : Int32,
) -> Int32 = "moonbit_uv_signal_start"

///|
#owned(signal)
extern "c" fn uv_signal_start_oneshot(
  signal : Signal,
  cb : (Signal, Int32) -> Unit,
  signum : Int32,
) -> Int32 = "moonbit_uv_signal_start_oneshot"

///|
pub fn Signal::start(
  self : Signal,
  cb : (Signal, Signum) -> Unit,
  signum : Signum,
  oneshot~ : Bool = false,
) -> Unit raise Errno {
  fn uv_cb(signal : Signal, signum : Int32) {
    cb(signal, signum)
  }

  let status = if oneshot {
    uv_signal_start(self, uv_cb, signum.0)
  } else {
    uv_signal_start_oneshot(self, uv_cb, signum.0)
  }
  if status < 0 {
    raise Errno::of_int(status)
  }
}

///|
#owned(signal)
extern "c" fn uv_signal_stop(signal : Signal) -> Int32 = "moonbit_uv_signal_stop"

///|
pub fn Signal::stop(self : Signal) -> Unit raise Errno {
  let status = uv_signal_stop(self)
  if status < 0 {
    raise Errno::of_int(status)
  }
}

///|
extern "c" fn uv_SIGHUP() -> Int32 = "moonbit_uv_SIGHUP"

///|
let _SIGHUP : Int32 = uv_SIGHUP()

///|
extern "c" fn uv_SIGINT() -> Int32 = "moonbit_uv_SIGINT"

///|
let _SIGINT : Int32 = uv_SIGINT()

///|
extern "c" fn uv_SIGQUIT() -> Int32 = "moonbit_uv_SIGQUIT"

///|
let _SIGQUIT : Int32 = uv_SIGQUIT()

///|
extern "c" fn uv_SIGABRT() -> Int32 = "moonbit_uv_SIGABRT"

///|
let _SIGABRT : Int32 = uv_SIGABRT()

///|
extern "c" fn uv_SIGTERM() -> Int32 = "moonbit_uv_SIGTERM"

///|
let _SIGTERM : Int32 = uv_SIGTERM()

///|
extern "c" fn uv_SIGWINCH() -> Int32 = "moonbit_uv_SIGWINCH"

///|
let _SIGWINCH : Int32 = uv_SIGWINCH()

///|
extern "c" fn uv_SIGPIPE() -> Int32 = "moonbit_uv_SIGPIPE"

///|
let _SIGPIPE : Int32 = uv_SIGPIPE()

///|
extern "c" fn uv_SIGPROF() -> Int32 = "moonbit_uv_SIGPROF"

///|
let _SIGPROF : Int32 = uv_SIGPROF()

///|
extern "c" fn uv_SIGTSTP() -> Int32 = "moonbit_uv_SIGTSTP"

///|
let _SIGTSTP : Int32 = uv_SIGTSTP()

///|
struct Signum(Int32)

///|
pub fn Signum::sighup() -> Signum {
  _SIGHUP
}

///|
pub fn Signum::sigint() -> Signum {
  _SIGINT
}

///|
pub fn Signum::sigquit() -> Signum {
  _SIGQUIT
}

///|
pub fn Signum::sigabrt() -> Signum {
  _SIGABRT
}

///|
pub fn Signum::sigterm() -> Signum {
  _SIGTERM
}

///|
pub fn Signum::sigwinch() -> Signum {
  _SIGWINCH
}

///|
pub fn Signum::sigpipe() -> Signum raise Errno {
  if _SIGPIPE == -1 {
    raise ENOSYS
  }
  _SIGPIPE
}

///|
pub fn Signum::sigprof() -> Signum raise Errno {
  if _SIGPROF == -1 {
    raise ENOSYS
  }
  _SIGPROF
}

///|
pub fn Signum::sigtstp() -> Signum raise Errno {
  if _SIGTSTP == -1 {
    raise ENOSYS
  }
  _SIGTSTP
}
