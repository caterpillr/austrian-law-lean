# Review: StKJHG §§ 4, 6, 7, 9, 24 bis 30, 32, 36 bis 40, 42, 43, 45, 50

Inoffiziell, keine Rechtsauskunft. Erst Gesetzestext und eigene Antworten, dann das Modell; nichts gebaut. Fragen im Ergebnis richtig.

**Zahl je Klasse: K1 2 · K2 4 · K3 4 · K4 5.**

## K1: falsches Rechtsergebnis
- **K1-1** `StKJHG/Anwaltschaft.lean`, `fuehrtGeschaefte`, `stkjhg_ohne_neubestellung_weiter`. § 39 Abs 3: Das Amt endet durch
  Verzicht, Tod oder Abberufung. Dafür gibt es keine Eingabe: Eine nach zwei Jahren Abberufene führt laut Modell weiter die
  Geschäfte (`some true`). Die Weiterführung in Abs 2 gilt nur „nach Ablauf“ der Amtsdauer. Vorschlag: Eingabe zum Amtsende
  nach Abs 3, die vorgeht; Satz und Gegenbeispiel anpassen.
- **K1-2** `StKJHG/Einrichtungen.lean`, `einsatzZulaessig`. `fachkraft = true` sperrt den zweiten Weg des § 9 Abs 1. Eine
  Fachkraft, die für diesen Tätigkeitsbereich nicht ausgebildet ist, aber geeignet, angeleitet und mit einer Tätigkeit ohne
  Fachausbildung befasst ist, bekommt `.nein`; als sonstige geeignete Person darf sie eingesetzt werden. Vorschlag: beide
  Wege mit `Wertung.oder` verbinden.

## K2: fehlende Voraussetzung, Altfall, im Code entschiedene Lesart
- **K2-1** `Erziehungshilfen.grundlage`. Gefahr im Verzug geht auch bei Zustimmung und schriftlicher Vereinbarung vor
  (`sofortUndAntrag`). § 30 Abs 2 verlangt die „notwendigen“ Anträge; § 29 Abs 1 stützt die Hilfe bei Einverständnis auf die
  Vereinbarung. Ob dann ein Antrag nötig ist, sagt der Text nicht. Vorschlag: eigener offener Ausgang oder ausgewiesene Lesart.
- **K2-2** `grundlage`, `stkjhg_ohne_zustimmung_nie_vereinbarung`. § 29 Abs 2: Abänderung und Aufkündigung brauchen die
  Schriftform. Wer bei bestehender (auch alter, § 50 Abs 1) Vereinbarung nur mündlich widerspricht, hat sie nicht gekündigt;
  das Modell gibt `gerichtsantrag`. Vorschlag: „Vereinbarung besteht, nicht schriftlich gekündigt“ als Eingabe, oder
  `zustimmung` ausdrücklich nur für den Abschluss und § 29 Abs 2 unter „Nicht modelliert“.
- **K2-3** `Erziehungshilfen.voraussetzungen`. § 50 Abs 1 Satz 1: Hilfen nach dem StJWG 1991 „sind ... weiterzuführen“. Für eine
  solche Alt-Hilfe ohne Abklärung und Hilfeplan gibt die Funktion `.nein`. Der Modulkopf nennt den Satz, die Funktion liest
  ihn nicht. Vorschlag: Eingabe „Alt-Hilfe“ (dann nicht `.nein`) oder ausgewiesene Einschränkung.
- **K2-4** `Einrichtungen.absehenMoeglich`. § 7 Abs 8 gilt nur für „Einrichtungen, die Kinder und Jugendliche betreuen“. Die
  Voraussetzung fehlt, und `einzelperson = true` mit anderer Bewilligung ergibt `.ja`, obwohl Abs 8 Einrichtungen meint.

## K3: Abgrenzung
- **K3-1** `Anwaltschaft.fuehrtGeschaefte`: Die Grenze 31. 12. 2014 hängt an `bestellt` statt am Tag `tag`. Wer vorher bestellt
  wurde und danach noch ohne Nachfolge im Amt ist, bekommt `none`, obwohl § 39 Abs 2 in dieser Fassung dann gilt. Ob sie
  Altbestellte erfasst, wäre als Lesart zu nennen.
- **K3-2** `Kostentragung.zuschussMoeglich`: § 43 Abs 2 Satz 2 (künftige Pflegepersonen, Qualifizierung) ist als nicht
  modelliert genannt, die Funktion antwortet dafür aber `.nein`, wenn keine Eigenständigkeit zu erwarten ist oder die Person
  nicht als antragsberechtigt gilt. Docstring einschränken.
- **K3-3** `Kostentragung`: § 43 Abs 3 Satz 2 („§ 34 gelten sinngemäß“) ist weder modelliert noch unter „Nicht modelliert“.
- **K3-4** `Zustaendigkeit`, Lesarten: Die Gegenlesart zu „mangels eines solchen“ (ein Hauptwohnsitz in der Steiermark; dann
  zählt der gewöhnliche Aufenthalt in der Steiermark trotz Hauptwohnsitz in Wien) wird nicht als solche benannt. Sie ist
  vertretbar, weil „in der Steiermark“ am Satzende alle Anknüpfungen erfassen kann. Benennen, auch bei der Frage zum Wohnsitz.

## K4: Prosa und kleine Unschärfen
- **K4-1** Die Köpfe sagen, vor dem Geltungsbeginn gäben die Funktionen `offen` oder `none`. `vertragVollstaendig`,
  `altbewilligungGilt`, `wichtigerGrund`, `vermittlungsEntgeltZulaessig` u. a. haben keinen Stichtag.
- **K4-2** § 51a Abs 3 nennt von §§ 7 und 25 nur § 7 Abs 6 und § 25 Abs 4. „Davor `offen`“ für die übrigen Absätze ist
  Vorsicht, nicht Geltungsbeginn; so benennen.
- **K4-3** `abklaerungPflicht`, `eigeneEinrichtungZulaessig`: bis auf den Stichtag Identitäten.
- **K4-4** `zuschussHoechstens`: Die Einheit (Betrag je Monat wie das Pflegekindergeld) steht nicht da.
- **K4-5** `frage_stmk_adoption_verein`: „darf der Verein“ gilt nach § 36 Abs 1 für private Kinder- und Jugendhilfeeinrichtungen,
  nicht für jeden Verein.

## Rechtsprechung und Durchsicht der Paragraphen
- Nachgelesen: §§ 8, 19 und 22 (ohne Wirkung auf die modellierten Antworten) sind zutreffend eingeordnet, ebenso § 41.
- Die beiden »…«-Stellen aus LVwG 40.14-2407/2025 stehen im Rechtssatz. Er stützt sich auf VwGH-Judikatur zum früheren
  Jugendwohlfahrtsrecht; ein Hinweis darauf wäre gut.
- Das RIS führt das Gesetz in den Normangaben als `KJHG Stmk 2013`. Die Suche nach der Norm `StKJHG` findet bei VwGH und LVwG
  deshalb nichts. Die Suche unter diesem Kürzel ist noch offen und vor dem Abschluss nachzuholen; die Wortsuche zeigte nur
  einen Teil der Treffer (darunter keine zu den Paragraphen dieses Pakets außer § 5).

## Erledigung

| Fund | Was geschah |
|---|---|
| K1-1 | `fuehrtGeschaefte` hat die Eingabe `amtBeendet` (§ 39 Abs 3), sie geht vor; Satz `stkjhg_amtsende_beendet`. |
| K1-2 | `einsatzZulaessig` verbindet beide Wege des § 9 Abs 1 mit `Wertung.oder`; Gegenbeispiel ergänzt. |
| K2-1 | Gefahr im Verzug bei Einverständnis: eigener Ausgang `sofortAntragOffen`. |
| K2-2 | `grundlage` fragt nach der bestehenden, nicht schriftlich gekündigten Vereinbarung; ohne Zustimmung `kuendigungFehlt`. |
| K2-3 | `voraussetzungen` hat die Eingabe `altHilfe` (§ 50 Abs 1), Ergebnis `offen`. |
| K2-4 | `absehenMoeglich`: Abs 8 verlangt eine Einrichtung (keine Einzelperson), die Kinder und Jugendliche betreut. |
| K3-1 | Stichtagsgrenze am geprüften Tag; Erfassung vorher Bestellter als Lesart genannt. |
| K3-2, K3-3 | Docstring und „Nicht modelliert“ in `Kostentragung` ergänzt. |
| K3-4 | Die Lesart ist nicht mehr im Code entschieden: `wohnsitzErfuellt` gibt für Hauptwohnsitz anderswo mit gewöhnlichem Aufenthalt in der Steiermark `offen`; Satz und Frage angepasst. |
| K4-1 bis K4-5 | Köpfe zum Geltungsbeginn berichtigt, Identitäten als ausgewiesen markiert, Zeitraum der Beträge genannt, Frage zur Adoption nennt die private Einrichtung; Hinweis zum älteren Recht bei LVwG 40.14-2407/2025. |
| Rechtsprechung unter „KJHG Stmk 2013“ | Nachgeholt, siehe nächster Abschnitt. |

## Nachtrag: Rechtsprechung und frühere Fassungen (28. 12. 2026)

Abgefragt: Normen `KJHG Stmk 2013` (VwGH, LVwG) und `JWG Stmk 1991` (VwGH).

* VwGH Ra 2020/11/0227: Bewilligung nach § 7 nur auf Antrag. Fehlte im Modell; neu `bewilligungMoeglich` mit Satz und Beispielen.
* VwGH Ra 2017/11/0257: kein Bescheid über den Kostenzuschuss nach § 43 Abs 3; im Kopf von `Kostentragung` angeführt.
* VwGH 2011/11/0005 und 2001/11/0158 (zum Gesetz von 1991): in `Erziehungshilfen` und `Einrichtungen` als solche gekennzeichnet.

Frühere Fassungen der §§ 7, 25, 39, 42 und 43 wurden gelesen. Die bisherigen Stichtagsgrenzen waren zum Teil zu spät: §§ 7, 25
und 39 gelten in den modellierten Punkten seit 31. 12. 2013; der Rückersatz nach § 42 Abs 2 galt schon vor 2024; die
Höchstgrenze nach § 43 Abs 3 seit 19. 12. 2017. Im Modell berichtigt.
