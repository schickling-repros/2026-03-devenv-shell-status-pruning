{ ... }:
{
  tasks."slow:dep" = {
    exec = ''
      echo dep-exec >> .devenv-repro.log
    '';
    status = ''
      echo dep-status >> .devenv-repro.log
      sleep 2
      exit 0
    '';
  };

  tasks."shell:setup" = {
    exec = ''
      echo setup-exec >> .devenv-repro.log
    '';
    status = ''
      echo setup-status >> .devenv-repro.log
      exit 0
    '';
    after = [ "slow:dep" ];
  };

  tasks."devenv:enterShell".after = [ "shell:setup" ];
}
