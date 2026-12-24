unit forktablecore;

{$MODE Delphi}

// GUI-free cheat table document validation shared by OpenSave and the
// FPCUnit test suite. Only depends on the FPC DOM units.

interface

uses
  DOM;

function FindCheatTableNode(doc: TXMLDocument): TDOMNode;
function IsValidCheatTableDocument(doc: TXMLDocument): boolean;
function CheatTableVersion(doc: TXMLDocument): string;

implementation

function FindCheatTableNode(doc: TXMLDocument): TDOMNode;
begin
  if doc = nil then
    exit(nil);
  result := doc.FindNode('CheatTable');
end;

function IsValidCheatTableDocument(doc: TXMLDocument): boolean;
begin
  result := FindCheatTableNode(doc) <> nil;
end;

function CheatTableVersion(doc: TXMLDocument): string;
var
  node: TDOMNode;
  attr: TDOMNode;
begin
  result := '';
  node := FindCheatTableNode(doc);
  if (node = nil) or (node.Attributes = nil) then
    exit;
  attr := node.Attributes.GetNamedItem('CheatEngineTableVersion');
  if attr <> nil then
    result := attr.NodeValue;
end;

end.
