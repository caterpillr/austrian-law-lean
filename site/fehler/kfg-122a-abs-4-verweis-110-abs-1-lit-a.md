---
titel: KFG § 122a Abs 4 verweist auf „§ 110 Abs. 1 lit. a“, § 110 Abs 1 hat seit 2013 keine Litera
bestimmung: § 122a Abs 4 Kraftfahrgesetz 1967 (KFG 1967), Lehrfahrten von Lehrlingen zum Berufskraftfahrer, mit § 110 Abs 1 KFG (Fahrschulbewilligung)
art: Verweis auf das falsche Ziel (Gliederung des Ziels später geändert, Verweis nicht nachgezogen)
issue: 1010
modul: AustrianLawLean/KFG/Lehrfahrten.lean
kurz: Betriebe mit den „im § 110 Abs. 1 lit. a angeführten sachlichen Voraussetzungen“ dürfen Lehrlinge ausbilden; § 110 Abs 1 ist seit 26. 2. 2013 ein Satz ohne Litera, der den Inhalt der früheren lit. a trägt.
---

## Wortlaut vorher und nachher

Heute (`NOR40213201`, Fassung vom 14. 12. 2026):

> § 122a Abs. 4: „Die theoretische Ausbildung und die praktische Grundausbildung haben in einer Fahrschule zu erfolgen; die Bezirksverwaltungsbehörde kann jedoch Betriebe zu dieser Ausbildung auf Antrag ermächtigen, die über die im § 110 Abs. 1 lit. a angeführten sachlichen Voraussetzungen sowie über ein dem § 116 bzw. § 117 entsprechendes Lehrpersonal verfügen.“

Das Ziel heute (`NOR40147637`, Fassung ab 26. Februar 2013; Überschrift: Sachliche Voraussetzungen für die Erteilung einer Fahrschulbewilligung):

> § 110 Abs. 1: „Die Fahrschulbewilligung (§ 108 Abs. 3) darf nur erteilt werden, wenn die für die theoretische und praktische Ausbildung von Fahrschülern erforderlichen Räume, ein geeigneter Übungsplatz und die Mittel für Lehrpersonen, Lehrbehelfe und Schulfahrzeuge sichergestellt sind.“

Das Ziel bis 25. Februar 2013 (`NOR12147253`, Fassung ab 16. Juli 1988):

> § 110 Abs. 1 (alt): „Die Fahrschulbewilligung (§ 108 Abs. 3) darf nur erteilt werden, wenn a) die für die theoretische und praktische Ausbildung von Fahrschülern erforderlichen Räume und die Mittel für Lehrpersonen, Lehrbehelfe und Schulfahrzeuge sichergestellt sind, b) (Anm.: Aufgehoben durch Abs. 1 VfGH, BGBl. Nr. 173/1987.)“

## Fassungsgeschichte

* **§ 122a Abs 4:** Der Verweis „§ 110 Abs. 1 lit. a“ steht in jeder Fassung, die das RIS führt: ab 21. 7. 1987 (`NOR12147266`), ab 1. 1. 1992 (`NOR12147297`), ab 1. 11. 1997 (`NOR12157627`), ab 25. 5. 2002 (`NOR40030672`), ab 1. 8. 2002 (`NOR40030673`), ab 9. 6. 2016 (`NOR40180879`) und ab 7. 3. 2019 (`NOR40213201`). Zwischendurch wurde das zuständige Organ geändert (Landeshauptmann, seit 1. 8. 2002 Bezirksverwaltungsbehörde), nicht der Verweis.
* **§ 110 Abs 1:** Von 16. 7. 1988 bis 25. 2. 2013 mit lit. a und (aufgehobener) lit. b (`NOR12147253`, RIS-Kopf: zuletzt geändert durch BGBl. Nr. 375/1988). Ab 26. 2. 2013 ein Satz ohne Litera, der auch den Übungsplatz nennt (`NOR40147637`, RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 43/2013). Die Inkrafttretensbestimmung in § 135 (`NOR40279606`) nennt § 110 nicht; welche Änderung die Litera entfernt hat, ist deshalb nur über den RIS-Kopf (BGBl. I Nr. 43/2013) belegt und nicht weiter geprüft. Eine ältere Fassung des § 110 vor dem 16. 7. 1988 führt das RIS nicht.
* **Der Verweis hatte also von 1988 (mindestens) bis 25. 2. 2013 ein Ziel.** Seit 26. 2. 2013 hat er keines; § 122a hat seither zwei neue Fassungen bekommen (ab 9. 6. 2016 und ab 7. 3. 2019), die Verweisstelle in Abs 4 blieb jedes Mal gleich. Ursprung nach dem Zeitpunkt (26. 2. 2013) nicht belegt; Materialien nicht durchgesehen.

## Was ungereimt ist

§ 122a Abs 4 lässt Betriebe zur Ausbildung von Lehrlingen zu, die „die im § 110 Abs. 1 lit. a angeführten sachlichen Voraussetzungen“ erfüllen. § 110 Abs 1 hat seit 26. Februar 2013 keine Litera; der Satz nennt die Räume, den Übungsplatz und die Mittel für Lehrpersonen, Lehrbehelfe und Schulfahrzeuge. Der Wortlaut der früheren lit. a (Räume, Mittel für Lehrpersonen, Lehrbehelfe, Schulfahrzeuge) steht im heutigen Satz wieder; zusätzlich nennt dieser den Übungsplatz. Nach dem Zusammenhang ist mutmaßlich „§ 110 Abs. 1“ gemeint; ob der Übungsplatz zu den in Bezug genommenen Voraussetzungen zählt, ergibt der Wortlaut nicht (der Verweis auf „lit. a“ hätte ihn nach alter Gliederung nicht umfasst). Das ist ein Schluss aus dem Text, keine Aussage darüber, wie die Behörde die Stelle anwendet.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung: keine zu § 122a gefunden (RIS-Abfrage nach der Norm „KFG 1967 § 122a“: je 0 Treffer bei Justiz, VwGH und VfGH). Zu § 110 gibt es 10 Rechtssätze beim VwGH und 2 beim VfGH; ob einer die Verweisstelle behandelt, wurde nicht geprüft.

## Was das Modell tut

`KFG.Lehrfahrten` (`grundausbildungErlaubt`) nimmt die Ermächtigung des Betriebs als Eingabe. Welche sachlichen Voraussetzungen der Betrieb genau braucht, rechnet das Modell nicht. Dasselbe gilt für zwei andere veraltete Verweise in § 122a: Abs 2 nennt die „Fahrlehrerberechtigung (§ 117)“, Abs 4 „§ 116 bzw. § 117“. Seit 1. Jänner 2024 steht die Berechtigung der Fahrlehrer in § 116, § 117 regelt nur mehr den Fahrlehrerausweis. Issue #1010 (gefunden mit dem Verweis-Prüfwerkzeug, Stichprobe zu #911, `reviews/2026-12-13-verweise-stichprobe.md`, Abschnitt 3 Nr. 13).
