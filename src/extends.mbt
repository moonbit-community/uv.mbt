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
pub extend Async with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Check with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend FsEvent with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend FsPoll with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Idle with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Pipe with ToHandle::{
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Pipe with ToStream::{
  of_stream,
  read_start,
  read_stop,
  write,
  try_write,
  listen,
  is_readable,
  is_writable,
  shutdown,
  set_blocking,
  write_queue_size,
}

///|
pub extend Poll with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Prepare with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Process with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Stream with ToHandle::{
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Stream with ToStream::{
  to_stream,
  of_stream,
  listen,
  set_blocking,
  write_queue_size,
}

///|
pub extend Tcp with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Tcp with ToStream::{
  to_stream,
  of_stream,
  read_start,
  read_stop,
  write,
  try_write,
  listen,
  is_readable,
  is_writable,
  shutdown,
  set_blocking,
  write_queue_size,
}

///|
pub extend Timer with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Tty with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Tty with ToStream::{
  to_stream,
  of_stream,
  read_start,
  read_stop,
  write,
  try_write,
  listen,
  is_readable,
  is_writable,
  shutdown,
  set_blocking,
  write_queue_size,
}

///|
pub extend Udp with ToHandle::{
  to_handle,
  of_handle,
  close,
  is_closing,
  loop_,
  fileno,
  os_sock,
  get_send_buffer_size,
  set_send_buffer_size,
  get_recv_buffer_size,
  set_recv_buffer_size,
}

///|
pub extend Connect with ToReq::{to_req, type_}

///|
pub extend Fs with ToReq::{to_req, type_}

///|
pub extend Fs with Cancelable::{cancel}

///|
pub extend GetAddrInfo with ToReq::{to_req, type_}

///|
pub extend GetNameInfo with ToReq::{to_req, type_}

///|
pub extend Random with ToReq::{to_req, type_}

///|
pub extend Shutdown with ToReq::{to_req, type_}

///|
pub extend UdpSend with ToReq::{to_req, type_}

///|
pub extend Work with ToReq::{to_req, type_}

///|
pub extend Work with Cancelable::{cancel}

///|
pub extend Write with ToReq::{to_req, type_}

///|
pub extend Sockaddr with ToSockaddr::{to_sockaddr, of_sockaddr, ip_name}

///|
pub extend SockaddrIn with ToSockaddr::{to_sockaddr, of_sockaddr, ip_name}

///|
pub extend SockaddrIn6 with ToSockaddr::{to_sockaddr, of_sockaddr, ip_name}

///|
pub extend Cond with Share::{share}

///|
pub extend Mutex with Share::{share}

///|
pub extend RwLock with Share::{share}

///|
pub extend Sem with Share::{share}

///|
pub extend Thread with Share::{share}
