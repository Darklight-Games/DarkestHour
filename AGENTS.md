# AGENTS.md

This is Darkest Hour: Europe '44-'45's agent guidelines document.

This repository is written in UnrealScript.

# Principles
* A solution that accomplishes the same thing by removing code is better than one that adds more code.

# Localization
* Use `localized string` for any text that will be shown to the player.
* Debug or logging text does not need to be localized.

# Build Tools
* Use `usagi build` to build the game.
* Use `usagi lint --format=concise` to find lint errors and warnings.
* Use `usagi format` to automatically format the entire codebase.

# Engine Source Code
* Depending on the user's environment, you may have access to the engine's source code. This source code would likely be located at `../UT2k4_v3369` relative to the `Red Orchestra` directory. This engine code will differ only very slightly from the shipped binaries.

# Pull Requests
* Always `lint` and `format` before opening a PR or making any commits.

# Package Inspection
* Use `usagi pkg` when you need to do deep package file inspection.

# LFS
* Our Git LFS bandwidth is metered, do not run operations that could use LFS bandwidth unless absolutely necessary.

# UnrealScript
* This project uses UnrealScript 2 syntax and conventions.
* All `*.uc` files must be encoded with Windows-1252.
    * Exception: `DH_MapData` classes are UTF-16 LE with a byte order mark, so that their text can contain characters outside Latin-1, such as curly quotes or dashes. The compiler maps each byte of a Windows-1252 file to the character with the same code, which garbles those characters. Git stores these files as UTF-8 (see `.gitattributes`).
* All `Object` and `Actor` references can be `none`, so always check for `None` before using them.
* If a function with a return type reaches its end without executing a `return` statement, it does **not** return a default value. The result is left untouched, so an assignment such as `X = Func();` leaves `X` unchanged. Always return a value explicitly on every code path, and take care when adding a missing `return` to an existing function, because it changes what callers that assign the result will see.

# Style
* Avoid repetitive casting by storing the result of a cast in a local variable.
* Class references should prefer to use unqualified class names when possible. For example, use `Class'DHGerVoice'` instead of `Class'DH_GerPlayers.DHGerVoice'` when the class is unambiguous.
* It is preferable to avoid nested control structures when possible. Consider refactoring code to use early returns or continue statements to reduce nesting depth.

## String Manipulation
* Use `$` to concatenate strings. For example: `FullString = "StringA" $ "StringB";` will result in `FullString` being `"StringAStringB"`.
* Use `@` to concatenate strings with a space character in between. For example: `FullString = "StringA" @ "StringB";` will result in `FullString` being `"StringA StringB"`.
* Use `Len(StringVar)` to get the length of a string.

# Naming Conventions
* Unless otherwise specified, use `PascalCase` for all class names, function names, and variable names.
* Boolean variables and functions should be named as yes/no questions (e.g., `bIsVisible`, `IsReady()`, `CanFire()`).
* All DH-specific classes should be prefixed with `DH_` or `DH`, depending on how class names are typically formed in the relevant package.

# Arrays
* Use static arrays (e.g., `var int MyFixedArray[10];`) when the size is known and fixed.
* Use dynamic arrays (e.g., `var array<int> MyDynamicArray;`) when the size is variable or unknown.
* When adding items to the end of dynamic arrays, use the syntax `MyDynamicArray[MyDynamicArray.Length] = NewItem;`.
* In non-private functions, all references must be checked for `None` before being used.
* In non-private functions, all array indices must be checked to ensure they are within bounds before being accessed.

# Replication
* Dynamic arrays (`array<T>`) cannot be replicated and should not be used for replicated variables. Use static arrays instead.
* In multi-player a client-to-server function (e.g., `ServerDeployEnd`) must be called from the "owning" client, otherwise the call is a no-op and will never reach the server.
* Functions that are intended to be run on non-authoritative actor instances (e.g., a player's game client) must be marked with `simulated`, otherwise their call is skipped and the default return value is returned.

# Comments
* Comments should not be overly verbose.
* A function must have a comment block with a brief description of its purpose. The meaning of arguments and return values should be documented only if it is not obvious.
* Use `//` for most comments, even when there are a few lines.
* Use `/* ... */` only for extensive multi-line comments.
* All explanatory comments should be complete sentences and use proper punctuation.

# Testing & Debugging
* The game code has no built-in unit testing framework and relies on manual testing.
* Use logging and debug messages to assist with testing and debugging.
* Functions with the `exec` modifier can be invoked from the console and are often used to run debug commands. `exec` functions are only invokable if the player is possessing the appropriate `Pawn` or `Controller`.
