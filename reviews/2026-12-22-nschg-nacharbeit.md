Prüfer: unabhängiger Claude-Subagent.

# Semantische Prüfung: Nachtschwerarbeitsgesetz (NSchG), Nacharbeit

Geprüft: `AustrianLawLean/NSchG/Begriffe.lean`, `Monat.lean`, `Sonderruhegeld.lean`, `AustrianLawLean/Fragen/Nachtschwerarbeit.lean`,
`AustrianLawLean/Faelle/Nachtschwerarbeit.lean` (jeweils ganz).

Maßstab: ganzer Gesetzestext (`texte.txt`, Fassung 13. 12. 2026), Rechtssatztexte, Volltext VwGH Ra 2019/11/0191, die übrigen
gespeicherten RIS-Seiten (VwGH 2011/11/0196 nur im Kopf und Sachverhalt gelesen, sein Rechtssatz im Wortlaut). Keine RIS-Abfrage.
Für den Beitragssatz eine Websuche (K2-3). Die Gegenbeispiele zu K2-1, K3-4 und K3-5 sind mit `#eval` nachgerechnet; das Projekt
wurde nicht gebaut.

## Klasse 1 (verdrehte Ungleichungen, falsche Rundung)

Keine. Geprüft und mit dem Wortlaut vereinbar: 22 bis 6 Uhr und 360 Minuten; unter –21 Grad; mehr als 85 dB (A); 240 und 120 Minuten;
2000 kcal; 6, 12, 18, 36 Arbeitstage; 2 vH samt Sonderzahlungen; 110 vH; fünf Prozentpunkte; Sperrjahre 1997 bis 2011, 2017, 2020 bis
2025; Alter 57 und 52; 180 von 360 und 240 Beitragsmonate; Einkommensgrenze „nicht übersteigt“.

## Klasse 2 (direkte sachliche Widersprüche)

**K2-1: Arbeitsunterbrechungen liefern ein festes Nein (`Monat.lean`, `Tage`, `nachtschwerarbeitsmonat`, `nachtschwerarbeitsmonatW`,
Abschnitt „Nicht modelliert“).** Art. XI Abs. 6 Satz 2: „Arbeitsunterbrechungen bleiben hiebei außer Betracht, solange die
Pflichtversicherung in der Pensionsversicherung weiterbesteht.“ Die Zusammenrechnung zählt starr Kalendermonate. Der Kopf sagt nur,
das „Fortbestehen“ der Pflichtversicherung bei Unterbrechungen sei nicht geprüft. Dass Unterbrechungen beim Zählen selbst außer
Betracht bleiben, ist weder modelliert noch als fehlend genannt.
Gegenbeispiel: diesen Monat 5 Tage, Vormonat ganz im Krankenstand (0), Monat davor 7 Tage. `nachtschwerarbeitsmonat true false false
⟨5, 0, 7, 0, 0, 0⟩ = false`. Bleibt der unterbrochene Monat außer Betracht, sind es 5 + 7 = 12 und der Monat zählt.
Vorschlag: eine Eingabe für Unterbrechungen (oder `t1` bis `t5` ausdrücklich als die vorangegangenen Monate ohne ganz unterbrochene
definieren und das als Lesart nennen, mit `offen`, soweit unklar), samt Beispielsatz; mindestens ein ehrlicher Eintrag unter „Nicht
modelliert“.

**K2-2: Feuerwehr und frühere Zeiträume (`Begriffe.lean`, „Nicht modelliert“, ‚Zeitliche Geltung‘).** Dort steht: „für frühere Arbeit
gilt das Modell nicht“ (vor dem 1. Jänner 2013). VwGH Ra 2019/11/0191, auf den sich derselbe Kopf dreimal stützt, betraf die Zeit vom
1. April 1997 bis 31. Dezember 2000 und hat darauf Art. VII Abs. 4 in der Fassung BGBl. I Nr. 30/2018 angewandt (Rz 1, 10, 15), im
Zusammenhang mit einem Verfahren über Sonderruhegeld. Dazu passt Art. XIII Abs. 13 (Feuerwehr-Monate vor dem 1. November 2012 zählen
für das Sonderruhegeld, soweit erforderlich). Gerade der alte Fall fällt also nicht unter anderes Recht.
Vorschlag: Satz ersetzen durch die Aussage, dass Abs 4 für das Sonderruhegeld auch auf frühere Zeiten angewandt wird (Art. XIII
Abs. 13; VwGH Ra 2019/11/0191), und nur die Wirkung für Meldung, Beitrag usw. vor 2013 als nicht modelliert führen.

**K2-3: Der Beitragssatz von 2 vH ist sehr wahrscheinlich nicht der geltende (`Faelle/Nachtschwerarbeit.lean`, `fall_beitrag`;
`Monat.lean`, `satzGesetz`; `Fragen`, `frage_nachtschwerarbeitsbeitrag`).** Der Fall antwortet „64 Euro“ unter der Annahme, keine
Verordnung nach Art. XI Abs. 5 habe den Satz geändert. Die WKO nennt für 2026 **3,80 %**
([Beitragswesen 2026](https://www.wko.at/entlohnung/beitragswesen-dienstnehmer-2026),
[Nachtschwerarbeit](https://www.wko.at/arbeitszeit/nachtschwerarbeit)). Die Suche zeigt außerdem einen Treffer im RIS
([NOR40219507](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40219507/NOR40219507.pdf)), laut Trefferbeschreibung eine
Verordnung über die Höhe des Beitrags, BGBl. II Nr. 373/2019; das Dokument wurde nicht geöffnet. Das sind Sekundärquellen und ein
ungelesener Treffer: vor einer Änderung im RIS nachlesen. Trifft es zu, wären es im Fall 121,60 Euro, die Frage wäre mit „Nein“ zu
beantworten, und die Fall-Frage „wie hoch ist der Beitrag“ ist derzeit falsch beantwortet.
Vorschlag: Verordnung lesen und den geltenden Satz mit Fundstelle führen; bis dahin im Fall keine Antwort „64 Euro“, sondern „offen;
nach dem Grundwert des Gesetzes wären es 64 Euro“.
Folgefrage zu `aenderungBeachtlich`: Ist der Satz von 2 auf 3,8 durch Verordnung gestiegen, passt das nicht ohne Weiteres zur Lesart
„Unterschied von mindestens fünf Prozentpunkten“. Nicht geklärt.

**K2-4: Art. XIII Abs. 11 als Monate „ohne entrichteten Beitrag“ (`Sonderruhegeld.lean`, „Nicht modelliert“, ‚Beitragsmonate‘).** „dazu
gehören … auch Monate ohne entrichteten Beitrag: … und bei Gleichstellung durch Kollektivvertrag nach freiwilliger
Beitragsleistung (Abs. 11)“. Abs. 11 zählt diese Monate nur, „soweit für diese Monate der Nachtschwerarbeits-Beitrag … freiwillig
geleistet wurde“, also mit entrichtetem Beitrag. Abs. 11 aus der Aufzählung herausnehmen und eigens nennen.

## Klasse 3 (überzogene Behauptungen, fehlende Voraussetzungen oder Sätze)

**K3-1: `leistungssache` ohne die Voraussetzung ‚Vorfrage‘ (`Sonderruhegeld.lean`).** Art. XII Abs. 3 greift, wenn das Vorliegen der
Nachtschwerarbeit „als Vorfrage“ zu entscheiden wäre. Die Funktion hat nur `feststellungRechtskraeftig` und ordnet ohne Feststellung
immer Antrag und Unterbrechung an, auch wenn es auf die Nachtschwerarbeit nicht ankommt (etwa wenn schon das Alter fehlt). Das Feld
ergänzen oder die Annahme in Docstring und Befund nennen.

**K3-2: `nsm_monoton` gilt nur für die erste Lesart (`Monat.lean`, Befund ‚Mehr Tage zählen nie weniger‘).** Der Satz spricht über
`nachtschwerarbeitsmonat`, die Antwort des Modells über beide Lesarten ist aber `nachtschwerarbeitsmonatW`. Für `…JeModell` und `…W`
ist nichts bewiesen. Satz für `…JeModell` ergänzen (und daraus `W`) oder den Befund auf die erste Lesart einschränken.

**K3-3: Befunde ohne ihre Bedingung.**
* `Begriffe.lean`, ‚Auf die Minute genau‘: „Eine Schicht von 0:00 bis 6:00 Uhr … ist Nachtarbeit“. `nachtarbeit_grenzen` setzt die
  Arbeitsbereitschaft auf `.nein`; bei `.ja` ist es keine. Ergänzen: „ohne erhebliche Arbeitsbereitschaft“.
* `Sonderruhegeld.lean`, ‚Jede Zahl auf beiden Seiten‘: „180 Beitragsmonate in den letzten 360 Kalendermonaten genügen, 179 nicht“.
  Mit 179 und insgesamt 240 besteht Anspruch. Ergänzen: „bei insgesamt weniger als 240“.

**K3-4: Mehrere Nächte in einer ‚Schicht‘ ergeben Ja (`Begriffe.lean`, `nachtarbeit`).** „Nicht modelliert“ beschränkt auf eine
Schicht von höchstens einem Tag und lässt die Zuordnung zur Nacht offen, die Funktion rechnet aber weiter: `nachtarbeit (3*60) (22*60)
.nein = .ja` (3 Stunden aus der einen und 3 aus der nächsten Nacht), `nachtarbeit (22*60) 2880 .nein = .ja` (länger als ein Tag).
Mindestens `dauer ≤ 1440` prüfen; bei Minuten aus zwei Nächten `offen`.

**K3-5: Unmögliche Eingaben werden still beantwortet.** `feuerwehrNachtschwerarbeit 500 500 true .ja = .ja` (zwischen 22 und 6 Uhr gibt
es nur 480 Minuten); `nachtschwerarbeitsmonat … ⟨40, 0, 0, 0, 0, 0⟩ = true`. `Sonderruhegeld` hat dafür `anspruchGeprueft`, die beiden
anderen Module nichts Entsprechendes.

## Klasse 4 (kleinere Unschärfen)

* **K4-1** `Begriffe.lean`, Befund Feuerwehr: „Für jede Minutenzahl unter 360 und ohne Schichtdienst“. Der Satz hat „oder“.
* **K4-2** `Fragen`, `frage_nachtschwerarbeitsmonat`: „in den zwei Monaten davor keine Nachtschwerarbeitstage (mit 7 Tagen im zweiten
  Monat davor …)“ ist missverständlich. Gemeint ist: im Monat vor dem Vormonat keine.
* **K4-3** `Begriffe.lean`, Z 3: „begehbaren“ ist weder Eingabe noch in den Docstrings von `kuehlraumEng`, `kuehlraumWeit`,
  `kuehlraumZ3` als Annahme genannt.
* **K4-4** `Begriffe.lean`, ‚Spannungen‘: RS0125486 spricht vom Wechsel zwischen „Tiefkühlräumen“ und sonstigen Arbeitsräumen. Das ist
  ein Anhaltspunkt für die enge Lesart (keine Entscheidung darüber) und sollte dort stehen. `offen` bleibt vertretbar.
* **K4-5** `Begriffe.lean`, ‚Rechtsprechung‘: Die Abfrage `NSchG ArtVII` (Justiz) hat auch OGH RS0112284 (8 ObA 274/98x) ergeben; er
  fehlt in der Liste, ohne Vermerk.
* **K4-6** `Begriffe.lean`, Docstring `Belastungen`: Ein Kollektivvertrag nach Abs 6 „kann hier als `ja` eingetragen werden“. Es gibt
  dafür kein Feld; man müsste ihn unter einer der Z 1 bis 11 eintragen. Gleiches für die Verordnung nach Abs 3, soweit sie über die
  Ziffern hinausgeht.
* **K4-7** `Monat.lean`: Der Befund ‚Jahre ohne Anpassung durch Verordnung‘ stützt sich auf `abs5_gesperrt_jahre`, das nur die
  Definition auswertet und nicht als ausgewiesen gekennzeichnet ist.
* **K4-8** `Sonderruhegeld.lean`, ‚Rechtsprechung‘: „(Quelle der Einordnung als Eingabe, keine Aussage über die Zulässigkeit)“ ist
  unverständlich.
* **K4-9** `Begriffe.lean`: Der Import `Grundlagen.WertungSchnittstelle` wird nicht verwendet.
* **K4-10** `Begriffe.lean`: Der Kopf sagt, Art. VII gelte in dieser Fassung seit 11. Jänner 2013, „Nicht modelliert“ nennt für Abs 4
  den 1. Jänner 2013 (Art. XIV Abs. 7). Beides erklären (Kundmachung und rückwirkendes Inkrafttreten, falls so).

## Ohne Fund

* Z 3: `kuehlraumZ3` und die beiden `…_gdw`-Sätze entsprechen den Definitionen; die Frage zum Wechsel antwortet richtig „Offen“.
* „bzw.“ in `nachtschwerarbeitsmonatW`: `offen` genau dort, wo die Lesarten abweichen.
* `randausfall` mit `0 < t0`: als Lesart genannt, `nsm_grenzen` zeigt das Beispiel.
* Scheinparameter: keine gefunden. `abs5Gesperrt` und `aenderungBeachtlich` sind ausdrücklich bzw. erkennbar an nichts angeschlossen.
* Fragen beginnen mit Ja, Nein oder Offen und beantworten das Gefragte; die Zahlen stimmen mit den Sätzen.
* Wörtliche Rechtsprechung (RS0125486, RS0051351, RS0115904, RS0153231, Ra 2019/11/0191, 2011/11/0196) stimmt mit den
  gespeicherten Texten.
* Fall: Die Monatsrechnung Jänner bis April ist richtig.

## Nebenbei (nicht Teil der fünf Dateien)

`AustrianLawLean.lean` importiert die NSchG-Module nicht; in `stand/`, `site/module.md` und `site/befunde.md` war nichts zum NSchG
(Bund) zu finden. Vor einem PR ist die Integration nachzuholen (`tools/integrieren.py`, `tools/module_erzeugen.py`), sonst schlägt das
Gate fehl.

Funde: Klasse 1: 0, Klasse 2: 4, Klasse 3: 5, Klasse 4: 10

## Erledigung

| Fund | Was getan wurde |
|---|---|
| K2-1 | `nachtschwerarbeitsmonatW` hat die Eingabe `arbeitsunterbrechung`: aus `nein` wird `offen` (`nsm_unterbrechung_offen`). |
| K2-2 | „Zeitliche Geltung“ in `Begriffe.lean` neu gefasst (VwGH Ra 2019/11/0191, Art. XIII Abs. 13). |
| K2-3 | **Nicht im RIS geprüft** (Abfrage war nicht möglich). Fall, Frage und `satzGesetz` sagen jetzt: geltender Satz offen, 2 vH ist nur der Wortlaut des Abs. 3. Offener Punkt. |
| K2-4 | Art. XIII Abs. 11 eigens genannt (nur bei freiwilliger Beitragsleistung). |
| K3-1 | `leistungssache` hat die Eingabe `alsVorfrage` und den Ausgang `keineVorfrage`. |
| K3-2 | `nsm_jeModell_monoton` ergänzt. |
| K3-3 | Beide Bedingungen in den Befunden ergänzt. |
| K3-4 | Dauer über einem Tag ist `offen`; Zusammenzählen zweier Nächte als Lesart unter „Nicht modelliert“. |
| K3-5 | Mehr als 480 Feuerwehrminuten und mehr als 31 Tage je Monat sind `offen`. |
| K4-1, K4-2, K4-3, K4-4, K4-6, K4-7, K4-8, K4-9 | Text bzw. Import geändert wie vorgeschlagen. |
| K4-5 | OGH RS0112284 in die Rechtsprechung aufgenommen (nicht verwendet). |
| K4-10 | Beide Daten in „Zeitliche Geltung“ erklärt. |
| Nebenbei | Integration im letzten Commit. |
