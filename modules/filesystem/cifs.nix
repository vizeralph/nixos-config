let
  credentials = "/etc/samba/credentials";
  mount = share: access: {
    device = "//192.168.50.1/${share}";
    fsType = "cifs";
    options = [
      "nodev"
      "noexec"
      "nofail"
      "nosuid"

      "x-systemd.automount"
      "x-systemd.idle-timeout=60"
      "x-systemd.mount-timeout=5s"

      "credentials=${credentials}"
      "seal"
      "noposix"
    ]
    ++ access;
  };
in
{
  fileSystems = {
    "/mnt/family" = mount "family" [
      "gid=smb"
      "file_mode=0660"
      "dir_mode=0770"
    ];
    "/mnt/personal" = mount "personal" [
      "uid=vize"
      "file_mode=0600"
      "dir_mode=0700"
    ];
  };
  systemd.tmpfiles.rules = [ "f ${credentials} 0600 root root - -" ];
  users.groups.smb.members = [ "vize" ];
}
