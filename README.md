# Look up alternate names for a sofa

**Interior design** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3303) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#look-up-alternate-names-for-a-sofa)

**What if the customer says couch?** A design studio might miss half its options because customers and suppliers use different names. A small list of alternatives can rescue a search.

Draw two doors marked sofa and couch. A description only needs to get through one of them.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-look-up-alternate-names-for-a-sofa.git
cd example-look-up-alternate-names-for-a-sofa
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | body |
| --- | --- |
| A | blue sofa |
| B | red couch |
| C | side table |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.furniture` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id
FROM unishop.furniture
WHERE body LIKE '%sofa%';
```

Search for sofa first. The blue piece comes back. The red one is still hiding behind another name.

### 2. Answer the question

```sql
SELECT id, body
FROM unishop.furniture
WHERE body LIKE '%sofa%' OR body LIKE '%couch%'
ORDER BY id;
```

Add couch as an alternative with or. Now both seats appear while the side table stays out.

```json
[
  {
    "id": "A",
    "body": "blue sofa"
  },
  {
    "id": "B",
    "body": "red couch"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Index the sample text in the `body` field with the SDK. Search for **sofa** using BM25, then look up each hit by its identifier. Change the words by passing search terms on the command line. A word index and a literal substring test can return different matches. The SQL step demonstrates the exact project rule. This extra command writes the sample word index, so only use it on your practice database.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Ask a colleague for a local name for the same item. Add it only if it really means the same thing here.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
