# Zweitprüfung: Wohnbauförderung Oberösterreich und Burgenland, förderbare Personen und Voraussetzungen

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Stand: 28. Dezember 2026. Geprüft: `OoeWBFG/FoerderbarePerson.lean`, `OoeWBFG/Voraussetzungen.lean`,
`BgldWFG/Foerderungswerber.lean`, `BgldWFG/Uebernahme.lean`, `Fragen/WohnbaufoerderungFoerderbar.lean`, erst Normtext und
Fragen, dann Code, zuletzt das erste Review. Kein Lean-Build.

**Ergebnis:** K1: 2, K2: 3, K3: 3, K4: 6. K1 und K2 sollten vor dem Merge behoben werden. Von den Korrekturen zum ersten
Review ist die zu den Maßnahmen (dort Klasse 1, 1) und die zu den Altdarlehen (dort Klasse 1, 3) unvollständig.

## Befunde

### K1: falsches Rechtsergebnis

**K1-1. Errichtung von Wohnraum durch natürliche Personen ergibt `nein`** (`BgldWFG/Foerderungswerber.lean`: `genannt`,
`werberZulaessig`)
- § 13 Abs 1 Z 1 lit b: „zur Sanierung von Wohnhäusern und Wohnungen und die Schaffung von Wohnraum“.
- `genannt .natuerlichePerson .schaffungWohnraum` ist wahr, `.errichtungWohnungen` und `.errichtungReihenhaeuser` sind
  falsch. Wer eine Wohnung errichtet, schafft Wohnraum. Die Konstruktoren von `Massnahme` überschneiden sich also noch immer.
- Ob „Schaffung von Wohnraum“ die Neuerrichtung umfasst, sagt das Gesetz nicht. Ein festes `nein` trägt der Text nicht.
- Vorschlag: für die natürliche Person bei diesen beiden Maßnahmen `.offen` (als Lesart im Kopf), Beispiel dazu.

**K1-2. Bauberechtigter als Förderungswerber „innerhalb seiner Wohnung“** (`OoeWBFG/Voraussetzungen.lean`: `ziffer`)
- § 13 Abs 1 Z 4: „dem Eigentümer oder Mieter einer Wohnung für die Sanierung innerhalb seiner Wohnung“. Bauberechtigte
  nennen nur Z 1 und Z 3.
- `ziffer .eigentuemerOderBauberechtigter .innerhalbDerWohnung = some 4`. Der gemeinsame Konstruktor macht den
  Bauberechtigten zum Berechtigten der Z 4.
- Vorschlag: Eigentümer und Bauberechtigten trennen, Bauberechtigter bei `.innerhalbDerWohnung` `none`.

### K2: falsche oder zu weit gehende Aussage

**K2-1. `haftungNachScheidung` kennt das Altdarlehen nicht** (`BgldWFG/Uebernahme.lean`)
- § 24 Abs 5: „noch nicht zur Gänze zugezählte Darlehen sind nach den bisherigen Bestimmungen weiter zu bearbeiten.“
- Der Kopf sagt, für solche Darlehen (Eingabe `altNichtZugezaehlt`) „antworten die Funktionen `none`“.
  `haftungNachScheidung` (§ 7 Abs 4) hat diese Eingabe nicht und antwortet nach neuem Recht.
- Vorschlag: Eingabe ergänzen wie bei `genuegt`, Beispiel dazu.

**K2-2. Dienstnehmerwohnungen entgegen der eigenen Lesart** (`BgldWFG/Foerderungswerber.lean`: `genannt`)
- Der Docstring sagt: „Dienstnehmerwohnungen als Wohnungen (**Lesart**)“.
- Dennoch ergeben `.natuerlichePerson` und `.interessensgemeinschaft` mit `.sanierungDienstnehmerwohnungen` `nein`, obwohl
  Z 1 lit b und Z 2 die Sanierung von Wohnungen nennen. `.bautraeger` mit `.errichtungDienstnehmerwohnungen` ergibt `nein`,
  obwohl Z 4 lit b die Errichtung von Wohnungen zur Übertragung nennt.
- Vorschlag: die drei Zweige an die Lesart anpassen oder `.offen` geben.

**K2-3. ‚Daueraufenthalt EU‘ ersetzt auch § 6 Abs 10** (`OoeWBFG/Voraussetzungen.lean`: `ueberlassungZulaessig`,
`traegerZulaessig`)
- § 13 Abs 2a, 3 und 4: „wobei die Voraussetzungen des § 6 Abs. 9 durch den Besitz des Aufenthaltstitels „Daueraufenthalt
  EU“ als erfüllt gelten.“ § 2 Z 13 lit a verlangt aber die „§ 6 Abs. 9 bis 13“, also auch den Nachweis des rechtmäßigen
  Aufenthalts aller Haushaltsmitglieder (Abs 10).
- `let a := if e.daueraufenthaltEU then Wertung.ja else e.litA` überschreibt die ganze lit a. Ist der Nachweis nach Abs 10
  offen (`litA = .offen` aus `FoerderbarePerson.abs9`), kommt trotzdem `ja`.
- Vorschlag: den Nachweis nach Abs 10 als eigenes Feld von `Empfaenger` führen und auch bei `daueraufenthaltEU` verlangen.

### K3: Lücke oder nicht ausgewiesene Lesart

**K3-1. `werberZulaessig` sagt `ja` aus § 13 allein** (`BgldWFG/Foerderungswerber.lean`)
- Docstring: „Darf an diesen Werber für diese Maßnahme gefördert werden?“. § 4 Abs 1 Z 8 schließt Bauvereinigungen mit
  nicht behobenen Mängeln und entzogener Gemeinnützigkeit aus, Z 9 verlangt von Bauträgern eine Erfüllungsgarantie. Beides
  wird nicht geprüft und bei dieser Funktion nicht genannt.
- Vorschlag: Docstring auf „nach § 13 Abs 1 genannt“ beschränken und die Vorbehalte unter „Nicht modelliert“ nennen.

**K3-2. Sanierung ohne § 6 Abs 3** (`OoeWBFG/Voraussetzungen.lean`: `sanierung`)
- § 6 Abs 3 gilt für jede Förderung („Eine Förderung darf nur gewährt werden, wenn“ normale Ausstattung gewährleistet und
  die Finanzierung gesichert ist). Das Modell prüft das nur bei `errichtung`. `sanierung` gibt auch bei ungesicherter
  Finanzierung `[]`. Weder Docstring noch „Nicht modelliert“ sagen das.
- Vorschlag: als Lücke ausweisen oder die Felder ergänzen.

**K3-3. Ausnahmen bei der Übernahme** (`BgldWFG/Uebernahme.lean`)
- § 4 Abs 1 Z 7 und § 16 Abs 5 erlauben Ausnahmen im Einzelfall, § 16 Abs 4 lässt Richtlinienbedingungen für die Übernahme
  durch Rechtsnachfolger zu. `.voraussetzungenFehlen` steht unter diesem Vorbehalt, der anders als im Modul
  `Foerderungswerber` nicht genannt ist.
- Vorschlag: unter „Nicht modelliert“ aufnehmen.

### K4: Text

**K4-1.** `BgldWFG/Foerderungswerber.lean`, „Befunde“: Gleichgestellte „können … nach dem Wortlaut nicht nach § 13 Abs 1 Z 2
eingeordnet werden“. Der Satz `beispiel_interessensgemeinschaft_offen` beweist `offen`. Vorschlag: „sind in Z 2 nicht
genannt; das Modell lässt es offen“.

**K4-2.** `site/befunde.md`, Zeile zur Wohnbauförderung: „wo das Gesetz eine Frage offen lässt, sagt das Modell ‚offen‘“
ist allgemeiner als jeder Satz (vgl. K1-1). Auch juristische Personen können Förderungswerber sein. Vorschlag: den
Halbsatz streichen.

**K4-3.** `foerderbar` gibt über der Einkommensgrenze `nein` und weist nicht auf die Ausnahme des § 7 Abs 1a (Eigentumserwerb
durch Verwandte in gerader Linie) und des § 13 Abs 2a hin. Vorschlag: ein Verweis im Docstring.

**K4-4.** `frage_ooe_notstandshilfe`: Das „Nein“ gilt nur ohne Befreiung nach § 6 Abs 12 oder 13. Vorschlag: als Annahme in
der Antwort nennen.

**K4-5.** `errichtung`: § 12 gilt nur für eine Förderung nach § 9 oder § 10. Die Förderungsart ist keine Eingabe, die
Annahme steht nicht im Docstring.

**K4-6.** Prüfblatt: Bgld § 9 ist nicht ohne Wirkung (Befreiung von Landesgebühren und Verwaltungsabgaben), § 15 begründet
eine Pflicht zur Endabrechnung. Beide gehören nicht zu den beanspruchten Voraussetzungen; die Begründung sollte das so
sagen.

## Ohne Befund

- Oö. § 6 Abs 9 bis 14: Gruppen, „mehr als fünf Jahre“, 54 und über 240 Monate, Anrechnung, Befreiungen, Stichtage.
- § 2 Z 12 (Haushaltseinkommen) und Z 13 lit b bis d; § 13 Abs 2, die Ausnahmen des Abs 2a, § 17.
- Bgld § 14 Abs 1 bis 5 und 7, § 18 Abs 1; § 7 Abs 1 bis 3 und 6 samt Zustimmung im Todesfall; § 8.
- EuGH C-94/20: Spruch Punkt 1 richtig wiedergegeben. LG Linz 32 R 119/19d (8. Juli 2021): Klage abgewiesen, keine
  Diskriminierung wegen ethnischer Zugehörigkeit, Kernleistung nicht mehr entscheidungsrelevant, Erstgericht hatte sie
  bejaht. Stimmt mit Kopf und Frage überein.
- § 6 Abs 9 bis 14 sind in beiden Fassungen ab 2020 wortgleich.
- Kein Widerspruch zu `OoeWBFG.Foerderungswerber`, `OoeWBFG.Beihilfe` und `BgldWFG.Grundsaetze` gefunden.

## Erledigung

| Fund | Was geschah |
|---|---|
| K1-1 | Errichtung von Wohnungen, Reihenhäusern und Dienstnehmerwohnungen durch natürliche Personen: `offen` (`genanntOffen`), mit Beispielen. |
| K1-2 | Eigentümer und Bauberechtigter getrennt; der Bauberechtigte fällt nicht unter Z 4. |
| K2-1 | `haftungNachScheidung` hat die Eingabe `altNichtZugezaehlt` und antwortet dann `none`. |
| K2-2 | Dienstnehmerwohnungen folgen in allen Zweigen der Lesart „als Wohnungen“. |
| K2-3 | Neues Feld `abs10`; der Titel ‚Daueraufenthalt EU‘ ersetzt nur Abs 9, mit Beispiel. |
| K3-1, K3-2, K3-3 | In Docstring bzw. „Nicht modelliert“ ausgewiesen. |
| K4-1 bis K4-5 | Texte angepasst. |
| K4-6 | Bgld §§ 9 und 15 gehören nicht zu den hier beanspruchten Voraussetzungen (Abgabenbefreiung, Endabrechnung) und bleiben unmodelliert. |

## Nachtrag: abschließende Durchsicht

Die Korrekturen aus der Erledigung und alle neuen Funktionen noch einmal neben den Gesetzestext gelegt. Zwei Änderungen:

- Burgenland, § 13 Abs 1 Z 3: Gemeinden und gemeinnützige Bauvereinigungen haben wie natürliche Personen die ‚Schaffung von
  Wohnraum‘ (lit d) in der Liste. Errichtung von Eigenheimen und Gruppenwohnbauten sowie Sanierung ganzer Wohnhäuser und von
  Gruppenwohnbauten durch sie sind deshalb `offen` statt `nein` (`genanntOffen`), mit Beispielen.
- Der Befund auf der Webseite nannte für Oberösterreich nur Staatsbürger und Gleichgestellte; jetzt steht dort auch der Weg
  für sonstige Personen (§ 6 Abs 9 Z 1 bis 3).
