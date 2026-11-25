{
  flake.modules.homeManager.cs-calendars.accounts.calendar.accounts = {
    cs-group-5 = {
      thunderbird = {
        enable = true;
        color = "#ff6600";
      };
      remote = {
        type = "caldav";
        url = "https://rooster.rug.nl/maat/api/2026-2027/schedule/2bab6ad5-7446-4aaf-9174-c06a70a9c973";
      };
    };

    cs-common = {
      remote = {
        type = "http";
        url = "https://rooster.rug.nl/maat/api/2026-2027/schedule/e8304396-ad3c-4b94-89d3-0cbd1a2e0464";
      };
      thunderbird = {
        enable = true;
        color = "#33ff33";
      };
    };
  };
}
