let
    Source = Excel.Workbook(File.Contents("C:\Users\Hp\OneDrive\Desktop\New data Cleaning file 2\New cleaning in progress\HR Employee Survey Responses.xlsx"), null, true),
    #"HR Survey Reponses_Sheet" = Source{[Item="HR Survey Reponses",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(#"HR Survey Reponses_Sheet", [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Response ID", Int64.Type}, {"Status", type text}, {"Department", type text}, {"Director", Int64.Type}, {"Manager", Int64.Type}, {"Supervisor", Int64.Type}, {"Staff", Int64.Type}, {"Question", type text}, {"Response", Int64.Type}, {"Response Text", type text}}),
    #"Trimmed Text" = Table.TransformColumns(#"Changed Type",{{"Department", Text.Trim, type text}, {"Status", Text.Trim, type text}, {"Question", Text.Trim, type text}, {"Response Text", Text.Trim, type text}}),
    #"Replaced Value" = Table.ReplaceValue(#"Trimmed Text","&","and",Replacer.ReplaceText,{"Question"}),
    #"Filtered Rows" = Table.SelectRows(#"Replaced Value", each true),
    #"Replaced Value1" = Table.ReplaceValue(#"Filtered Rows","Incomplete",null,Replacer.ReplaceValue,{"Status"}),
    #"Removed Duplicates" = Table.Distinct(#"Replaced Value1", {"Response ID"}),
    #"Added Conditional Column" = Table.AddColumn(#"Removed Duplicates", "Role", each if [Director] = 1 then "Director" else if [Manager] = 1 then "Manager" else if [Supervisor] = 1 then "Supervisor" else "Staff"),
    #"Removed Columns" = Table.RemoveColumns(#"Added Conditional Column",{"Director", "Manager", "Supervisor", "Staff"})
in
    #"Removed Columns"
