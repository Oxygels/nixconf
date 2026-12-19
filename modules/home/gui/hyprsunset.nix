{ ... }:
{
  services.hyprsunset = {
    enable = true;
    settings = {
      profile = {
        time = "0:00";
        temperature = 4500;
      };
    };
  };
}
