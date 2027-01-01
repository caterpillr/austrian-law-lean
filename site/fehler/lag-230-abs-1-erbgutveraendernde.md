---
titel: LAG § 230 Abs 1 nennt krebserzeugende Stoffe mit der Gefahrenklasse der erbgutverändernden
bestimmung: § 230 Abs 1 Landarbeitsgesetz 2021 (LAG)
art: Redaktionsfehler (ausgefallene Worte)
issue: keines
modul: AustrianLawLean/LAG/Arbeitsstoffe.lean
kurz: ‚krebserzeugende (Gefahrenklasse 3.5 – Keimzellmutagenität)‘ passt nicht zusammen. Vermutlich sind ‚3.6 – Karzinogenität), erbgutverändernde (Gefahrenklasse‘ ausgefallen.
---

## Wortlaut

§ 230 Abs 1 LAG (`NOR40232849`): „Stehen krebserzeugende (Gefahrenklasse 3.5 – Keimzellmutagenität), fortpflanzungsgefährdende (Gefahrenklasse 3.7 – Reproduktionstoxizität) oder biologische Arbeitsstoffe der Risikogruppe 3 oder 4 in Verwendung, müssen die Arbeitgeberinnen und Arbeitgeber ein Verzeichnis jener Arbeitnehmerinnen und Arbeitnehmer führen, die der Einwirkung dieser Arbeitsstoffe ausgesetzt sind.“

## Was ungereimt ist

Keimzellmutagenität ist die Gefahrenklasse der erbgutverändernden Stoffe, nicht der krebserzeugenden. Dasselbe Gesetz ordnet in § 225 Abs 1 (`NOR40232844`) richtig zu: „Krebserzeugende (Gefahrenklasse 3.6 – Karzinogenität), erbgutverändernde (Gefahrenklasse 3.5 – Keimzellmutagenität)“. Ebenso lautet die Aufzählung in § 47 Abs 1 ASchG, der dieselbe Pflicht für andere Betriebe regelt.

## Seit wann

Seit der Stammfassung: [BGBl. I Nr. 78/2021](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2021_I_78/BGBLA_2021_I_78.html) hat denselben Text. Die Materialien wurden nicht gelesen.

## Folge

Nach dem Wortlaut ist unklar, ob für Beschäftigte, die erbgutverändernden Stoffen ausgesetzt sind, ein Verzeichnis zu führen ist.

## Was das Modell tut

`LAG.Arbeitsstoffe.verzeichnisNoetig` sagt für krebserzeugende Stoffe ja und für erbgutverändernde `offen`.
