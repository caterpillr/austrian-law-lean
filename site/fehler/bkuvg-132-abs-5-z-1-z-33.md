---
titel: B-KUVG § 132 Abs 5 Z 1 verweist auf die falsche Ziffer des § 30a ASVG
bestimmung: § 132 Abs 5 Z 1 Beamten-Kranken- und Unfallversicherungsgesetz
art: Verweis auf das falsche Ziel
issue: keines
modul: AustrianLawLean/BKUVG/Verwaltungskoerper.lean
kurz: § 132 Abs 5 Z 1 nennt für die Reisekosten die Richtlinien nach § 30a Abs 1 Z 33 ASVG; die Richtlinien zum Reisekostenersatz stehen in Z 31.
---

## Wortlaut vorher und nachher

§ 132 Abs 5 Z 1 B-KUVG, heute geltend:

> „Die Mitglieder der Verwaltungskörper haben Anspruch auf Ersatz der Reise- und Aufenthaltskosten nach Maßgabe von Richtlinien nach § 30a Abs. 1 Z 33 ASVG.“

§ 30a Abs 1 ASVG, heute geltend:

> „31. für den Ersatz der Reise- und Aufenthaltskosten für die Mitglieder der Verwaltungskörper unter Bedachtnahme auf § 3 Abs. 1 Gebührenstufe 3 der Reisegebührenvorschrift 1955, BGBl. Nr. 133;“

> „33. zur einheitlichen Vollzugspraxis der Versicherungsträger bzw. bestimmter Gruppen von Versicherungsträgern im Bereich des Melde-, Versicherungs- und Beitragswesens sowie des Service-Entgelts samt Rückerstattung (§ 31c Abs. 3 bis 5) nach Anhörung der in Betracht kommenden gesetzlichen Interessenvertretungen;“

## Fassungsgeschichte

Der Verweis auf Z 33 steht schon im Text der Kundmachung BGBl. I Nr. 100/2018 (Sozialversicherungs-Organisationsgesetz), die an anderen Stellen Z 31 für dieselben Richtlinien nennt.

## Was ungereimt ist

Z 33 betrifft das Melde-, Versicherungs- und Beitragswesen, nicht Reisekosten. Gemeint ist offenbar Z 31.

## Aussage der Materialien

Die Erläuterungen zu BGBl. I Nr. 100/2018 wurden nicht gelesen.

## Was das Modell tut

`BKUVG.Verwaltungskoerper.verguetung` rechnet nur, dass Reise- und Aufenthaltskosten zustehen; die Richtlinie selbst ist nicht gerechnet.
