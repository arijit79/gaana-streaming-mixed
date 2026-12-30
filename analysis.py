import pandas as pd
df = pd.read_csv("data/gaana_streaming_mixed_cleaned.csv", parse_dates=["date"])
print(df.groupby("music_genre").agg(records=("record_id","count"), total=("streams_per_user_month","sum"), flag_rate=("subscribed_or_renewed","mean")).sort_values("total",ascending=False))
print(df.set_index("date").resample("M")["streams_per_user_month"].sum())
print("Correlation:", df[["streams_per_user_month","skip_rate_percent"]].corr().iloc[0,1])
