# 🎁 Myší dárkovník

Appka pro Marka a Dreiku na plánování dárků: **komu jaký dárek a kdo ho zařídí.** Funguje na telefonu i na počítači, bez přihlášení. Data jsou sdílená, změny se mezi zařízeními propisují živě.

🔗 https://andostalkova.github.io/Mysi-darkovnik/

## První spuštění

1. Otevři odkaz v telefonu a **přidej appku na plochu** (iPhone Safari: Sdílet → Přidat na plochu; Android Chrome: menu ⋮ → Přidat na plochu).
2. Otevři ji z ikony na ploše a vyber svoji myšku (**An** nebo **Marek**). Výběr je napořád. Na iPhonu má appka na ploše vlastní paměť, proto se vybírá až tam.

## Záložky

| Záložka | Co ukazuje |
|---|---|
| **Přehled** | Pro každou příležitost sloupce podle příjemců, v nich dárky s nákupčím a termínem. Dárky bez příležitosti jsou v sekci „Bez příležitosti". |
| **Příležitost** | Seznam dárků s filtrem podle příležitosti |
| **Příjemce** | Seznam dárků s filtrem podle příjemce |
| **Nákupčí** | Seznam dárků s filtrem podle nákupčího, předvybraný na mě |
| **⏳ Waiting list** | Odložené dárky (nápady na později) seskupené podle příjemce |

Všechny záložky umí filtr **📅 podle termínu** „koupit do". Odložené dárky jsou vidět jen ve Waiting listu.

## Dárek

- **Pole:** název, příležitost (nepovinná), příjemce, cena, koupit do, kdo to koupí, odkaz, důležité, tajné.
- **Přidat:** **+ Nový dárek**. **Upravit:** klepnutí na kartičku v Přehledu, jinde ✏️. **Smazat:** × (mimo Přehled).
- **Koupeno:** kolečko vlevo. V Přehledu má každý dárek štítek „✓ koupeno" / „čeká" a u příjemce i příležitosti je souhrn (např. 2/3). Koupený dárek je světlejší, ale nepřeškrtnutý.
- **! Důležité:** zelený pruh a vykřičník.
- **🔒 Tajné:** vidí ho jen ten, kdo ho zadal.
- **Odložit na jindy:** v poli „Kdo to koupí" vybrat **⏳ Odložit na jindy**. Ve Waiting listu je to u nového dárku předvybrané. Příležitost může zůstat prázdná.
- **Vrátit z Waiting listu:** **↩ Beru si to** (nákupčím se stane moje myška) nebo ✏️ a vybrat jiného nákupčího.
- **Odznak** s počtem mých nehotových dárků je na ikoně appky přidané na plochu (ne na všech telefonech).

## Rozložení

Na telefonu jeden sloupec. Od šířky 900 px je appka širší, seznamy jsou ve 2–3 sloupcích a formulář ve třech.

## Technické

| | |
|---|---|
| Soubory | `index.html` (celá appka: HTML, CSS a JavaScript, bez buildu), `projekt.MD` (zadání a stav), `README.md` |
| Hosting | GitHub Pages, repozitář `andostalkova/Mysi-darkovnik` (veřejný), větev `main`, kořen |
| Data | Supabase (stejný projekt jako Myší úkolárna), tabulka `gifts`, živá synchronizace, bez přihlášení, veřejný klíč v `index.html` |
| Identita | Zvolená myška je v `localStorage` (`mysi-darkovnik-me`) |
| Waiting list | Odložený dárek má v poli `person` hodnotu „Odložit na jindy" (žádný zvláštní sloupec) |

**Nasazení nové verze:** na GitHubu **Add file → Upload files**, přetáhnout `index.html`, **Commit changes**. Za 1–2 minuty je na webu. Na telefonu appku zavřít a otevřít znovu.

**Tabulka `gifts`** (SQL Editor → New query → Run):

```sql
create table if not exists public.gifts (
  id text primary key,
  title text not null default '',
  occasion text not null default '',
  recipient text not null default '',
  price numeric,
  date text not null default '',
  person text not null default '',
  link text not null default '',
  important boolean not null default false,
  secret boolean not null default false,
  owner text not null default '',
  done boolean not null default false,
  created bigint not null default 0
);

alter table public.gifts enable row level security;
create policy "public read gifts"   on public.gifts for select using (true);
create policy "public insert gifts" on public.gifts for insert with check (true);
create policy "public update gifts" on public.gifts for update using (true) with check (true);
create policy "public delete gifts" on public.gifts for delete using (true);

alter publication supabase_realtime add table public.gifts;
```

## Omezení

- **Myška se po výběru nedá změnit.** Při omylu je nutné smazat data webu v prohlížeči (nebo appku z plochy odebrat a přidat znovu).
- **Tajné dárky** jsou skryté jen v appce, v databázi ne. Pro rodinná překvapení to stačí.
- **Bezpečnost:** kdo zná adresu a umí číst kód, může dárky číst i měnit. Do appky nepiš nic citlivého (adresy, čísla karet, hesla).
- U odloženého dárku se neukládá, kdo ho měl původně koupit.

*Stav k 10. 12. 2026*
