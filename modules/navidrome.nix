{
  drive,
  music
}:
{ ... }:
{
  virtualisation.arion.projects.navidrome.settings = {
    services.navidrome.service = {
      image = "navidrome/navidrome:latest";
      user = "1000:1000";

      volumes = [
        "${drive}/navidrome:/data"
        "${music}:/music:ro"
      ];

      ports = [
        "127.0.0.1:8091:4533"
      ];

      environment = {
        ND_LOGLEVEL="debug";
      };

      restart = "unless-stopped";
    };
  };
}
