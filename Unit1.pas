//------------------------------------------------------------------------------------------------------------
//********* Sobre ************
//Autor: Gisele de Melo
//Esse código foi desenvolvido com o intuito de aprendizado para o blog codedelphi.com, portanto não me
//responsabilizo pelo uso do mesmo.
//
//********* About ************
//Author: Gisele de Melo
//This code was developed for learning purposes for the codedelphi.com blog, therefore I am not responsible for
//its use.
//------------------------------------------------------------------------------------------------------------
unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,  System.Net.HttpClient,
  System.Net.URLClient, System.JSON, Vcl.ExtCtrls, Vcl.Imaging.jpeg, Vcl.Imaging.pngimage;

type
  TForm1 = class(TForm)
    btnConsumirApi: TButton;
    imgAvatar: TImage;
    mmValue: TMemo;
    mmContent: TMemo;
    procedure btnConsumirApiClick(Sender: TObject);
  private
    procedure ConsumirAPIREST;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}


procedure TForm1.btnConsumirApiClick(Sender: TObject);
begin
  ConsumirAPIREST;
end;


procedure TForm1.ConsumirAPIREST;
var
  Http: THTTPClient;
  Response: IHTTPResponse;
  JSONObj: TJSONObject;
  URL, URLImagem: string;
  ImgResponse: IHTTPResponse;
  ImgStream: TMemoryStream;
  ContentType: string;
  Jpeg: TJPEGImage;
  Png: TPngImage;

begin
  mmContent.Lines.Clear;
  mmValue.Lines.Clear;
  Http := THTTPClient.Create;
  try
    URL := 'https://api.chucknorris.io/jokes/random';
    Response := Http.Get(URL);

    if Response.StatusCode = 200 then
    begin
      mmContent.Lines.Add(Response.ContentAsString());
      JSONObj := TJSONObject.ParseJSONValue(Response.ContentAsString) as TJSONObject;
      try
        mmValue.Lines.Clear;
        mmValue.Lines.Add('frase: ' + JSONObj.GetValue<string>('value'));
        mmValue.Lines.Add('url: ' + JSONObj.GetValue<string>('url'));

        // Baixar avatar
        URLImagem := JSONObj.GetValue<string>('icon_url');
        ImgResponse := Http.Get(URLImagem);

        if ImgResponse.StatusCode = 200 then
        begin
          ImgStream := TMemoryStream.Create;
          try
            ImgResponse.ContentStream.Position := 0;
            ImgStream.CopyFrom(ImgResponse.ContentStream, -1);
            ImgStream.Position := 0;

            ContentType := ImgResponse.HeaderValue['Content-Type'];

            if ContentType.Contains('jpeg') then
            begin
              Jpeg := TJPEGImage.Create;
              try
                Jpeg.LoadFromStream(ImgStream);
                imgAvatar.Picture.Assign(Jpeg);
              finally
                Jpeg.Free;
              end;
            end
            else if ContentType.Contains('png') then
            begin
              Png := TPngImage.Create;
              try
                Png.LoadFromStream(ImgStream);
                imgAvatar.Picture.Assign(Png);
              finally
                Png.Free;
              end;
            end
            else
              ShowMessage('Formato não suportado: ' + ContentType);
          finally
            ImgStream.Free;
          end;
        end;
      finally
        JSONObj.Free;
      end;
    end
    else
      ShowMessage('Erro: ' + Response.StatusCode.ToString);
  finally
    Http.Free;
  end;
end;

end.
