# Winning the Draft: Can The Numbers Help NBA Teams Save Millions?

DSAN 5000 final project by Ryan Levine. It looks for NBA draft "scouting mistakes" using college stats, combine data, and recruiting ratings for 702 D1 players drafted 2008–2022.

**Live site:** https://rlevine.georgetown.domains/DSAN_5000/Final_Project/

## Rebuilding

1. Get a free CollegeBasketballData key and put it in a `.env` file in the project root:
   `CBBD_API_KEY=your-key-here`
2. Install packages: `pip install nba_api cbbd pandas scikit-learn seaborn statsmodels python-dotenv`
3. Run the notebooks in order: data collection, data cleaning, EDA, unsupervised, supervised. Data is saved to `data/`, which is git-ignored.
4. Run `./deploy.sh` to render the site with Quarto and upload it.