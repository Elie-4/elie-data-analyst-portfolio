// Power Query M: import the clean CSV.
// Update the path to the location where you save the project.
let
    Source = Csv.Document(
        File.Contents("C:\\YOUR_PATH\\03_world_indicators_PowerBI\\data\\world_indicators_clean.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(PromotedHeaders,{
        {"Country", type text}, {"Region", type text}, {"Year", Int64.Type},
        {"GDP", type number}, {"Population_Total", Int64.Type},
        {"Life_Expectancy_Female", type number}, {"Life_Expectancy_Male", type number},
        {"Birth_Rate", type number}, {"CO2_Emissions", type number},
        {"Internet_Usage", type number}, {"Health_Exp_Pct_GDP", type number}
    }, "en-US"),
    TrimmedText = Table.TransformColumns(ChangedTypes,{
        {"Country", Text.Trim, type text}, {"Region", Text.Trim, type text}
    })
in
    TrimmedText
