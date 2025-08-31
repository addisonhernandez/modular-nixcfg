# [todo] `util` is too generic. Once this gets bigger, split it into sensible chunks
{ lib }:
let
  inherit (lib) attrsets fileset strings;

  /**
    Evaluates to a string input or a provided default fallback

    # Inputs

    - [fallback] evaluated and returned as a fallback default value
    - [maybeStr] if a string, evaluate and return, otherwise fallback

    # Type

    ```
      strOrFallback :: String -> a -> String
    ```

    # Example

    ```nix
      strOrFallback "default value" 42
      => "default value"
    ```
  */
  strOrFallback =
    fallback: maybeStr: if builtins.isString maybeStr then maybeStr else fallback;

  /**
    Boolean that represents whether a file is a nix file
    Useful as the predicate to filter attributes in lib.filterAttrs

    # Inputs

    - [name] the file name
    - [type] the type of the file (one of "regular" "directory" "symlink")

    # Type

    ```
      isNixFile :: String -> String -> Bool
    ```

    # Example

    ```nix
      isNixFile "default.nix" "regular"
      => true
    ```
  */
  isNixFile = name: type: type == "regular" && strings.hasSuffix ".nix" name;

  /**
    Import all .nix files within a directory

    # Inputs

    - [path] directory containing .nix files to import

    # Type

    ```
      importNixFiles :: Path -> List
    ```

    # Example

    ```nix
      importNixFiles ./.
      => [ {...} ]
    ```
  */
  importNixFiles =
    path:
    path
    |> builtins.readDir
    |> attrsets.filterAttrs isNixFile
    |> attrsets.mapAttrsToList (fileName: _: path + "/${fileName}")
    |> map import;

  /**
    List nix files contained within `path` or its subdirectories

    # Inputs

    - [path] directory to begin the search for .nix files

    # Type

    ```
      listlistNonDefaultNixFilesRecursive :: Path -> List
    ```

    # Example

    ```nix
      listNonDefaultNixFilesRecursive /etc/nixos
      => [ "/etc/nixos/flake.nix" "/etc/nixos/subdir/module.nix" ]
    ```
  */
  listNonDefaultNixFilesRecursive =
    path:
    fileset.toList (
      fileset.fileFilter (file: file.hasExt "nix" && file.name != "default.nix") path
    );

  /**
    Filter a list of groups to those which exist in the system configuration

    # Inputs

    - [cfgGroups] List of existing groups (`config.users.groups`)
    - [targetGroups] List of desired groups for the user

    # Type

    ```
      ifGroupExists :: List -> List -> List
    ```

    # Example
    ```nix
      ifGroupExists config.users.groups [ "wheel" "haxors" ]
      => [ "wheel" ]
    ```
  */
  ifGroupExists = cfgGroups: builtins.filter (g: builtins.hasAttr g cfgGroups);
in
{
  inherit
    ifGroupExists
    importNixFiles
    isNixFile
    listNonDefaultNixFilesRecursive
    strOrFallback
    ;
}
