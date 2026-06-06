import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# chart style
sns.set_theme(style="whitegrid")
plt.rcParams["figure.figsize"] = (10,6)
plt.rcParams["font.size"] = 11
plt.rcParams["axes.titleweight"] = "bold"
plt.rcParams["axes.titlesize"] = 14
plt.rcParams["figure.figsize"] = (10,6)
plt.rcParams["font.size"] = 11

def courier_chart():
    
    # courier data
    df = pd.read_csv(
        "Courier Performance Analysis/Courier SLA Percentage Analysis.csv"
    )

    df = df[
        df["delivery_status"] == "Critical Delay"
    ]

    df = df.sort_values(
        by="percentage_share",
        ascending=True
    )

    plt.figure()

    ax = sns.barplot(
        data=df,
        x="percentage_share",
        y="courier"
    )

    plt.title(
        "Critical Delay Percentage by Courier",
        fontsize=14,
        weight="bold"
    )

    plt.xlabel("Critical Delay (%)")
    plt.ylabel("Courier")

    for container in ax.containers:
        ax.bar_label(
            container,
            fmt="%.2f%%"
        )

    plt.tight_layout()

    plt.savefig(
        "Charts/Courier_Critical_Delay.png",
        dpi=300,
        bbox_inches="tight"
    )

    plt.close()
    
def city_chart():
    
    # city bottlenecks
    df = pd.read_csv(
        "City & Zone Bottleneck Analysis/City Bottleneck Analysis.csv"
    )

    plt.figure()

    sns.scatterplot(
        data=df,
        x="total_orders",
        y="avg_delay",
        s=200
    )

    for _, row in df.iterrows():
        plt.text(
            row["total_orders"] + 10,
            row["avg_delay"],
            row["city"]
        )

    plt.title("City Bottleneck Analysis")

    plt.xlabel("Total Orders")
    plt.ylabel("Average Delay (Days)")

    plt.tight_layout()

    plt.savefig(
        "Charts/City_Bottleneck.png",
        dpi=300,
        bbox_inches="tight"
    )

    plt.close()

def zone_chart():
    
    # zone delays
    df = pd.read_csv(
        "City & Zone Bottleneck Analysis/Zone Performance Analysis.csv"
    )

    df = df.sort_values(
        by="avg_delay",
        ascending=True
    )

    plt.figure()

    ax = sns.barplot(
        data=df,
        x="avg_delay",
        y="zone"
    )

    plt.title(
        "Average Delay by Zone",
        fontsize=14,
        weight="bold"
    )

    plt.xlabel("Average Delay (Days)")
    plt.ylabel("Zone")

    for container in ax.containers:
        ax.bar_label(
            container,
            fmt="%.2f"
        )

    plt.tight_layout()

    plt.savefig(
        "Charts/Zone_Performance.png",
        dpi=300,
        bbox_inches="tight"
    )

    plt.close()
    
def monthly_chart():
    
    # monthly trend
    df = pd.read_csv(
        "Monthly Trend Analysis/Monthly Avg Delay Trend.csv"
    )

    plt.figure()

    sns.lineplot(
        data=df,
        x="month_no",
        y="avg_delay",
        marker="o",
        linewidth=3
    )

    for x, y in zip(
        df["month_no"],
        df["avg_delay"]
    ):
        plt.text(
            x,
            y + 0.01,
            f"{y:.2f}",
            ha="center"
        )

    plt.title(
        "Monthly Average Delay Trend"
    )

    plt.xlabel("Month")
    plt.ylabel("Average Delay (Days)")

    plt.tight_layout()

    plt.savefig(
        "Charts/Monthly_Trend.png",
        dpi=300,
        bbox_inches="tight"
    )

    plt.close()
    
def category_chart():
    
    # category delays
    df = pd.read_csv(
        "Category Analysis/Category-wise average delay.csv"
    )

    df = df.sort_values(
        by="avg_delay",
        ascending=False
    )

    plt.figure()

    ax = sns.barplot(
        data=df,
        x="category",
        y="avg_delay"
    )

    plt.title(
        "Average Delay by Category"
    )

    plt.xlabel("Category")
    plt.ylabel("Average Delay (Days)")

    plt.xticks(rotation=25)

    for container in ax.containers:
        ax.bar_label(
            container,
            fmt="%.2f"
        )

    plt.tight_layout()

    plt.savefig(
        "Charts/Category_Risk.png",
        dpi=300,
        bbox_inches="tight"
    )

    plt.close()

def weight_chart():
    
    # weight delays
    df = pd.read_csv(
        "Weight Analysis/Weight-wise average delay.csv"
    )

    plt.figure()

    ax = sns.barplot(
        data=df,
        x="weight_category",
        y="avg_delay"
    )

    plt.title(
        "Average Delay by Weight Category"
    )

    plt.xlabel("Weight Category")
    plt.ylabel("Average Delay (Days)")

    for container in ax.containers:
        ax.bar_label(
            container,
            fmt="%.2f"
        )

    plt.tight_layout()

    plt.savefig(
        "Charts/Weight_Analysis.png",
        dpi=300,
        bbox_inches="tight"
    )

    plt.close()
    
if __name__ == "__main__":
    
    courier_chart()
    city_chart()
    zone_chart()
    monthly_chart()
    category_chart()
    weight_chart()

    print("Dashboard charts created successfully.")
    