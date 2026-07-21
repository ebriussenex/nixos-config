{ ... }:

{
  sops.age.keyFile = "/home/zkh/.config/sops/age/keys.txt";
  sops.defaultSopsFile = ../../secrets/secrets.yaml;
  sops.secrets.git_id = { };

}
