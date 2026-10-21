"""Generates ForeTrack's synthetic mock dataset (deterministic).

All lenders, trustees, case numbers and addresses are fictional.
Usage: python tool/generate_mock_data.py assets/data/properties.json
"""
import json
import random
import sys
from datetime import datetime, timedelta, timezone

rng = random.Random(20261020)
TODAY = datetime(2026, 10, 20, 12, 0, tzinfo=timezone.utc)

METROS = {
    "LA": {
        "state": "LA",
        "count": 55,
        "areas": [
            ("Baton Rouge", "70808", "East Baton Rouge Parish", 30.405, -91.140, 180, 420),
            ("Baton Rouge", "70806", "East Baton Rouge Parish", 30.448, -91.128, 120, 280),
            ("Baton Rouge", "70810", "East Baton Rouge Parish", 30.352, -91.088, 200, 450),
            ("Baton Rouge", "70805", "East Baton Rouge Parish", 30.488, -91.150, 60, 150),
            ("Baton Rouge", "70816", "East Baton Rouge Parish", 30.428, -91.040, 150, 300),
            ("Baton Rouge", "70802", "East Baton Rouge Parish", 30.443, -91.168, 80, 220),
            ("Baker", "70714", "East Baton Rouge Parish", 30.588, -91.168, 90, 180),
            ("Denham Springs", "70726", "Livingston Parish", 30.470, -90.955, 140, 280),
            ("Zachary", "70791", "East Baton Rouge Parish", 30.648, -91.156, 180, 350),
            ("Prairieville", "70769", "Ascension Parish", 30.302, -90.972, 220, 420),
        ],
        "streets": ["Perkins Rd", "Highland Rd", "Government St", "Jefferson Hwy",
                    "Staring Ln", "Bluebonnet Blvd", "Siegen Ln", "Florida Blvd",
                    "Old Hammond Hwy", "Hundred Oaks Ave", "Park Blvd", "Acadian Thruway",
                    "Magnolia Wood Ave", "Stanford Ave", "Plank Rd", "Airline Hwy",
                    "Burbank Dr", "Lee Dr", "Cypress St", "Live Oak Blvd", "Range Ave",
                    "Main St", "Church St", "Pecan Grove Dr", "Bayou Fountain Ave"],
    },
    "TX": {
        "state": "TX",
        "count": 50,
        "areas": [
            ("Houston", "77008", "Harris County", 29.799, -95.411, 350, 750),
            ("Houston", "77004", "Harris County", 29.725, -95.365, 180, 450),
            ("Houston", "77016", "Harris County", 29.858, -95.300, 90, 180),
            ("Houston", "77026", "Harris County", 29.800, -95.330, 80, 170),
            ("Houston", "77083", "Harris County", 29.695, -95.650, 160, 280),
            ("Houston", "77092", "Harris County", 29.832, -95.470, 200, 380),
            ("Pasadena", "77506", "Harris County", 29.700, -95.200, 120, 230),
            ("Katy", "77449", "Harris County", 29.835, -95.730, 220, 360),
            ("Spring", "77373", "Harris County", 30.060, -95.380, 180, 300),
            ("Sugar Land", "77478", "Fort Bend County", 29.620, -95.620, 280, 500),
        ],
        "streets": ["Yale St", "Heights Blvd", "Studewood St", "Almeda Rd",
                    "Scott St", "Tidwell Rd", "Lockwood Dr", "Bellfort Ave",
                    "Wilcrest Dr", "Bissonnet St", "Antoine Dr", "Pinemont Dr",
                    "Red Bluff Rd", "Spencer Hwy", "Fry Rd", "Mason Rd", "Aldine Westfield Rd",
                    "Cypresswood Dr", "Dairy Ashford Rd", "Kirkwood Rd", "Pecan Ln",
                    "Magnolia St", "Oak Forest Dr", "Live Oak St", "Hickory Hollow Ln"],
    },
    "GA": {
        "state": "GA",
        "count": 45,
        "areas": [
            ("Atlanta", "30310", "Fulton County", 33.727, -84.420, 180, 380),
            ("Atlanta", "30315", "Fulton County", 33.705, -84.385, 150, 320),
            ("Atlanta", "30318", "Fulton County", 33.790, -84.445, 220, 480),
            ("Atlanta", "30331", "Fulton County", 33.715, -84.530, 160, 300),
            ("Decatur", "30032", "DeKalb County", 33.740, -84.265, 160, 320),
            ("East Point", "30344", "Fulton County", 33.675, -84.445, 140, 260),
            ("College Park", "30349", "Fulton County", 33.620, -84.480, 130, 250),
            ("Stone Mountain", "30083", "DeKalb County", 33.795, -84.200, 150, 280),
            ("Marietta", "30060", "Cobb County", 33.940, -84.540, 200, 380),
            ("Lithonia", "30058", "DeKalb County", 33.720, -84.110, 150, 270),
        ],
        "streets": ["Ralph David Abernathy Blvd", "Cascade Rd", "Lee St", "Metropolitan Pkwy",
                    "Jonesboro Rd", "Hollywood Rd", "Donald Lee Hollowell Pkwy", "Campbellton Rd",
                    "Candler Rd", "Glenwood Rd", "Main St", "Washington Rd", "Old National Hwy",
                    "Redan Rd", "Rockbridge Rd", "Roswell St", "Powder Springs St",
                    "Covington Hwy", "Peachtree Ave", "Dogwood Dr", "Magnolia Way",
                    "Pine Valley Rd", "Ashby St", "Lucile Ave", "Oakview Rd"],
    },
}

LENDERS = ["Gulf Coast Mortgage Servicing", "Pinecrest Home Loans, LLC", "Summit National Bank",
           "Magnolia Federal Savings", "Lone Star Lending Corp.", "Peachtree Mortgage Trust",
           "Keystone Loan Servicing, LLC", "Riverbend Bank, N.A.", "Harbor Point Mortgage",
           "Crescent Capital Lending", "Bluewater Home Finance", "Cardinal Mortgage Company"]
TRUSTEES = {
    "LA": [None],  # Judicial state: sheriff's sale, no trustee.
    "TX": ["Barrett & Cole, PLLC", "Whitfield Trustee Services", "Southern Trustee Corp.",
           "Mason Reid Law Group"],
    "GA": ["Delta Default Services", "Whitfield Trustee Services", "Hollis & Grant, LLP",
           "Southern Trustee Corp."],
}
TYPES = [("single_family", 70), ("townhouse", 10), ("condo", 8), ("multi_family", 8), ("land", 4)]
STAGES = [("pre_foreclosure", 40), ("auction", 31), ("bank_owned", 24), ("sold_removed", 5)]


def weighted(options):
    total = sum(w for _, w in options)
    r = rng.uniform(0, total)
    for v, w in options:
        r -= w
        if r <= 0:
            return v
    return options[-1][0]


def first_tuesdays():
    out = []
    for y, m in [(2026, 11), (2026, 12), (2027, 1), (2027, 2)]:
        d = datetime(y, m, 1, 10, 0, tzinfo=timezone.utc)
        while d.weekday() != 1:
            d += timedelta(days=1)
        out.append(d)
    return out


def la_wednesdays():
    d = TODAY.replace(hour=10, minute=0) + timedelta(days=1)
    while d.weekday() != 2:
        d += timedelta(days=1)
    return [d + timedelta(weeks=i) for i in range(10)]


def future_auction(state, soon_bias=False):
    if state == "LA":
        dates = la_wednesdays()
        return dates[rng.choice([0, 0, 1, 1, 2]) if soon_bias else rng.randrange(len(dates))]
    dates = first_tuesdays()
    return dates[0] if soon_bias else rng.choice(dates[:3])


def past_auction(state):
    d = TODAY - timedelta(days=rng.randint(20, 160))
    target = 2 if state == "LA" else 1
    while d.weekday() != target:
        d -= timedelta(days=1)
    return d.replace(hour=10, minute=0)


def iso(d):
    return d.astimezone(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ") if d else None


def round_to(v, step):
    return int(round(v / step) * step)


def apn_for(state):
    if state == "LA":
        return f"{rng.randint(100000, 999999):07d}"
    if state == "TX":
        return f"{rng.randint(10**12, 10**13 - 1)}"
    return f"{rng.randint(10, 18)} {rng.randint(1000, 2999):04d}{rng.randint(10, 99)} {rng.randint(1000, 9999)}"


def case_for(state, year):
    if state == "LA":
        return f"C-{rng.randint(730000, 749999)} Sec. {rng.randint(21, 27)}"
    if state == "TX":
        return f"TS No. {year % 100}-{rng.randint(10000, 99999)}-TX"
    return f"TS# GA-{year % 100}-{rng.randint(100000, 999999)}"


def build(idx, state_key, metro):
    city, zipc, county, clat, clng, vmin, vmax = rng.choice(metro["areas"])
    state = metro["state"]
    ptype = weighted(TYPES)
    stage = weighted(STAGES)

    lat = round(clat + rng.gauss(0, 0.011), 6)
    lng = round(clng + rng.gauss(0, 0.013), 6)

    value = round_to(rng.uniform(vmin, vmax) * 1000, 1000)
    if ptype == "land":
        value = round_to(value * rng.uniform(0.2, 0.35), 1000)
        beds = baths = 0
        sqft = None
        year_built = None
        lot = rng.randint(8000, 60000)
    else:
        if ptype == "condo":
            beds = rng.choice([1, 2, 2, 3])
            lot = None
        elif ptype == "townhouse":
            beds = rng.choice([2, 3, 3, 4])
            lot = rng.randint(1400, 3200)
        elif ptype == "multi_family":
            beds = rng.choice([4, 4, 6, 8])
            lot = rng.randint(6000, 14000)
        else:
            beds = rng.choice([2, 3, 3, 3, 4, 4, 5])
            lot = rng.randint(4800, 16000)
        baths = rng.choice([1.0, 1.5, 2.0, 2.0, 2.5, 3.0]) if beds > 1 else 1.0
        if ptype == "multi_family":
            baths = float(beds // 2)
        sqft = round_to(beds * rng.uniform(420, 620) + rng.uniform(150, 500), 10)
        year_built = rng.randint(1948, 2019)

    street = f"{rng.randint(100, 9899)} {rng.choice(metro['streets'])}"
    if ptype == "condo":
        street += f" Unit {rng.choice(['A', 'B', ''])}{rng.randint(101, 420)}"

    lender = rng.choice(LENDERS)
    trustee = rng.choice(TRUSTEES[state_key])
    history = []
    default_date = auction_date = reo_date = None
    opening_bid = list_price = None

    if stage == "pre_foreclosure":
        default_date = TODAY - timedelta(days=rng.randint(6, 120), hours=rng.randint(0, 20))
        history.append({"date": iso(default_date), "stage": "pre_foreclosure",
                        "title": "Notice of default recorded" if state != "LA" else "Petition for executory process filed"})
        if rng.random() < 0.5:
            auction_date = future_auction(state)
            notice = default_date + timedelta(days=rng.randint(3, 25))
            if notice < TODAY:
                history.append({"date": iso(notice), "stage": "pre_foreclosure",
                                "title": "Notice of sale filed"})
        equity_pct = rng.uniform(0.04, 0.55)
        equity = round_to(value * equity_pct, 500)
    elif stage == "auction":
        default_date = TODAY - timedelta(days=rng.randint(70, 260))
        auction_date = future_auction(state, soon_bias=rng.random() < 0.35)
        history.append({"date": iso(default_date), "stage": "pre_foreclosure",
                        "title": "Notice of default recorded" if state != "LA" else "Petition for executory process filed"})
        sched = default_date + timedelta(days=rng.randint(30, 60))
        history.append({"date": iso(sched), "stage": "auction",
                        "title": "Scheduled for auction" if state != "LA" else "Sheriff's sale scheduled"})
        if rng.random() < 0.3:
            moved = min(TODAY - timedelta(days=rng.randint(1, 10)), sched + timedelta(days=rng.randint(20, 60)))
            history.append({"date": iso(moved), "stage": "auction", "title": "Auction date postponed"})
        opening_bid = round_to(value * rng.uniform(0.42, 0.88), 100)
        equity = value - opening_bid
    elif stage == "bank_owned":
        default_date = TODAY - timedelta(days=rng.randint(230, 420))
        auction_date = past_auction(state)
        reo_date = auction_date + timedelta(days=rng.randint(1, 12))
        history.append({"date": iso(default_date), "stage": "pre_foreclosure",
                        "title": "Notice of default recorded" if state != "LA" else "Petition for executory process filed"})
        history.append({"date": iso(auction_date - timedelta(days=rng.randint(30, 50))), "stage": "auction",
                        "title": "Scheduled for auction" if state != "LA" else "Sheriff's sale scheduled"})
        history.append({"date": iso(reo_date), "stage": "bank_owned", "title": "Reverted to lender at auction"})
        list_price = round_to(value * rng.uniform(0.76, 0.96), 1000)
        listed = reo_date + timedelta(days=rng.randint(10, 30))
        if listed < TODAY:
            history.append({"date": iso(listed), "stage": "bank_owned",
                            "title": f"Listed for sale at ${list_price:,}"})
            if rng.random() < 0.35:
                list_price = round_to(list_price * rng.uniform(0.92, 0.97), 1000)
                cut = min(TODAY - timedelta(days=rng.randint(1, 6)), listed + timedelta(days=rng.randint(14, 40)))
                history.append({"date": iso(cut), "stage": "bank_owned",
                                "title": f"Price reduced to ${list_price:,}"})
        equity = value - list_price
    else:
        default_date = TODAY - timedelta(days=rng.randint(200, 400))
        auction_date = past_auction(state)
        history.append({"date": iso(default_date), "stage": "pre_foreclosure",
                        "title": "Notice of default recorded" if state != "LA" else "Petition for executory process filed"})
        history.append({"date": iso(auction_date), "stage": "sold_removed",
                        "title": rng.choice(["Sold to third party at auction", "Foreclosure cancelled — loan reinstated"])})
        opening_bid = round_to(value * rng.uniform(0.5, 0.8), 100)
        equity = value - opening_bid

    history.sort(key=lambda e: e["date"])
    latest = datetime.strptime(history[-1]["date"], "%Y-%m-%dT%H:%M:%SZ").replace(tzinfo=timezone.utc)
    last_updated = max(latest, TODAY - timedelta(days=rng.randint(0, 9), hours=rng.randint(0, 23),
                                                  minutes=rng.randint(0, 59)))
    last_updated = min(last_updated, TODAY - timedelta(minutes=rng.randint(5, 90)))

    return {
        "id": f"{state.lower()}-{idx:04d}",
        "address": {"street": street, "city": city, "state": state, "zip": zipc, "county": county},
        "lat": lat,
        "lng": lng,
        "stage": stage,
        "estimatedValue": value,
        "openingBid": opening_bid,
        "listPrice": list_price,
        "estimatedEquity": int(equity),
        "beds": beds,
        "baths": baths,
        "sqft": sqft,
        "lotSize": lot,
        "yearBuilt": year_built,
        "propertyType": ptype,
        "apn": apn_for(state),
        "lender": lender,
        "trustee": trustee,
        "caseNumber": case_for(state, default_date.year),
        "defaultDate": iso(default_date),
        "auctionDate": iso(auction_date),
        "reoDate": iso(reo_date),
        "imageUrls": [],
        "lastUpdated": iso(last_updated),
        "statusHistory": history,
    }


def main(out):
    props = []
    idx = 1
    for key, metro in METROS.items():
        for _ in range(metro["count"]):
            props.append(build(idx, key, metro))
            idx += 1
    for p in props:
        for k in [k for k, v in p.items() if v is None]:
            del p[k]
    data = {
        "source": "ForeTrack synthetic sample data. Fictional records for demo purposes only.",
        "generatedAt": iso(TODAY),
        "properties": props,
    }
    with open(out, "w", encoding="utf8") as f:
        json.dump(data, f, indent=1)
    from collections import Counter
    print(len(props), Counter(p["stage"] for p in props), Counter(p["address"]["state"] for p in props))


if __name__ == "__main__":
    main(sys.argv[1])
