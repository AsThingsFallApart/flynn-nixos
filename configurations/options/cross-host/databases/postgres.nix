/**
 * {
 *   name = "/etc/nixos/configurations/options/cross-host/databases/postgres.nix";
 *   purpose = "define postgres package and installation options";
 * };
 */
let
  machineAdminName = "loser";
  databaseAdminName = "gardener";
in 
  { pkgs, ... }: {
    users.users.${databaseAdminName} = {
      isNormalUser = true;
      description = "database admin";
    };

    services.postgresql = {
      enable = true;
      package = pkgs.postgresql_17;
      
      settings = {
        log_connections = true;
        log_statement = "all";
        logging_collector = true;
        log_disconnections = true;
        timezone = "America/New_York";
        datestyle = "DMY";
      };

      ensureDatabases = [
        "${machineAdminName}"
        "${databaseAdminName}"
      ];
      ensureUsers = [
        {
          name = "${machineAdminName}";
          ensureDBOwnership = true;
        }
        {
          name = "${databaseAdminName}";
          ensureDBOwnership = true;
          ensureClauses = {
            login = true;
            createdb = true;
          };
        }
      ];

      # don't set the password in option `initialScript`; this entire file goes to the Nix store (public)
      # instead, psql as 'postgres' ("sudo -u postgres psql"), then the following SQL commands:
      # ''
      # ALTER ROLE ${databaseAdminName} WITH PASSWORD '${databaseAdminPassword}';
      # ''

      # initialScript = pkgs.writeText "initialize-sula-database" ''
      # '';

      # identMap = ''
      #   # mapName         systemName  databaseRoleName
      #   loser_as_gardener loser       ${databaseAdminName}
      # '';
    };

    services.postgresqlBackup = {
      enable = true;
    };
  }
