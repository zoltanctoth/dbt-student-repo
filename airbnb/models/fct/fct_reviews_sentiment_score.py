from textblob import TextBlob

def get_sentiment(text):
    return TextBlob(text).sentiment.polarity

def model(dbt, session):
    dbt.config(
        materialized="table", 
        packages=["textblob", "snowflake-connector-python[pandas]"]
    )

    review_df = dbt.ref("fct_reviews")

    final_df = review_df.to_pandas()

    final_df["SENTIMENT_SCORE"] = final_df["REVIEW_TEXT"].apply(get_sentiment)

    return final_df