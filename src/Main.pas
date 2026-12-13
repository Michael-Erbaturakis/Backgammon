Program Backgammon;

Uses
  UGame,
  raylib,
  EventLog;

Const
  screenWidth = 800;
  screenHeight = 450;

Var
  BackgammonGame : TGame;
  Logger : TEventLog;

Begin
  Try
    Logger := TEventLog.Create(nil);
    Logger.LogType := ltFile;
    Logger.FileName := 'backgammon-log';
    Logger.Active := True;

    Logger.Info('Application started');
    Logger.Debug('Loading configuration');
    Logger.Warning('Configuration missing');
    Logger.Error('Failed to load resource');

    BackgammonGame := TGame.Create;
    BackgammonGame.SetupBoard;

    InitWindow(screenWidth, screenHeight, 'raylib [core] example - basic window');
    SetTargetFPS(60);
    While Not WindowShouldClose() Do
    Begin
      BeginDrawing();
      ClearBackground(RAYWHITE);
      DrawText('Backgammon', 190, 200, 20, LIGHTGRAY);
      EndDrawing();
    End;
    CloseWindow();
  finally
    Logger.Free;
  End;
End.
