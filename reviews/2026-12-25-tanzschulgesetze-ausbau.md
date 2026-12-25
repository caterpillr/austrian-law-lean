# Semantisches Review vom 25. Dezember 2026: Tanzschulgesetze Wien, Oberösterreich, Steiermark (Betrieb, Verlust, Übergang, Strafen)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/WrTanzG/Betrieb.lean`, `OoeTanzG/Betrieb.lean`, `StmkTanzG/Betrieb.lean`, `AustrianLawLean/Fragen/TanzschulenAusbau.lean`, die
Änderungen an den Köpfen der drei `Bewilligung.lean`.

## Prüfumfang

* Zuerst die drei Gesamtfassungen (RIS, 25. 12. 2026), die Fragentexte und die Signaturen gelesen und Antworten und Grenzfälle notiert, dann mit
  dem Modell verglichen.
* Wörtliche Zitate der Modulköpfe gegen die Gesetzestexte verglichen: ohne Fehlzitat. Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind
  von Hand aus den Definitionen gerechnet.
* Als „ohne Wirkung“ geführte Stellen nachgelesen (Wien § 1, OÖ §§ 1 und 5, Stmk § 26a und weitere); Wirkung haben Wien § 16 Abs 2 (Fund 3.1) und
  Stmk § 26a enthält entgegen dem Kopf eine Regel (Fund 4.4).
* Rechtsprechung, eine Abfrage wiederholt (`--suchworte Tanzschule --gericht Vwgh`): 9 Treffer wie im Kopf, keiner zu den modellierten Stellen.

**Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 9, Klasse 4: 7.**

## Klasse 2: Sachliche Widersprüche

**2.1 Wien § 12 Abs 4: „immer zu entziehen“ und „verliert die Befugnis“**
`WrTanzG/Betrieb.lean`, `unzuverlaessig_immer_entziehen`, `entziehungWegenPerson`, `gf_hilft_nicht_bei_unzuverlaessigkeit`, erster Befund.
Von der Entziehung nach Abs 2 Z 2 kann die Behörde bei Insolvenz (§ 4 Abs 1 Z 2) absehen, wenn die weitere Erteilung „vorwiegend im Interesse der
Gläubiger gelegen ist“. Wer nur wegen Insolvenz unzuverlässig ist, verliert die Befugnis also nicht zwingend; `absehenZulaessig .z2 true .ja = .ja`
im selben Modul sagt das.
Vorschlag: Satz umbenennen und Docstring, Befund auf „der Entziehungsgrund liegt vor; bei bloßer Insolvenz kann nach Abs 4 abgesehen werden“
ändern (oder die Funktion mit Insolvenzfall und Gläubigerinteresse dreiwertig machen).

**2.2 OÖ § 2 Z 2: Die Drei-Monats-Grenze wird ohne Kennzeichnung auf jede Bescheinigung angewandt**
`OoeTanzG/Betrieb.lean`, `bescheinigungAktuell`.
„diese Bescheinigungen dürfen im Zeitpunkt der Anmeldung nicht älter als drei Monate sein“ steht in dem Halbsatz über die Ersatzbescheinigungen
(eidesstattliche oder feierliche Erklärung). Ob die Grenze auch für die gewöhnliche Bescheinigung der Heimatbehörde gilt, ist zumindest offen. Das
Modell antwortet für eine vier Monate alte gewöhnliche Bescheinigung `some .nein`.
Vorschlag: Eingabe „Ersatzbescheinigung“; für diese wie bisher, sonst nach Ablauf `offen`; Lesart in den Kopf.

**2.3 Stmk § 5: Die eigenen Gründe des Rechtsträgers fehlen**
`StmkTanzG/Betrieb.lean`, `ausschlussRechtstraeger`.
Abs 2 (Personen mit maßgebendem Einfluss) tritt neben Abs 1. Eine GmbH als Anzeigende, deren Insolvenzverfahren mangels Vermögens nicht eröffnet
wurde (Abs 1 Z 3, „über das Vermögen der/des Anzeigenden“), liefert mit `[] false` dennoch `some false`. Wien hat dafür `traegerInsolvenzGrund`.
Außerdem gilt Abs 3 für jede anzeigende Person, auch eine natürliche; der Name führt dort irre.
Vorschlag: Eingabe `eigenerGrund` ergänzen und ein Beispiel; Funktion etwa `ausschlussAbs2und3` nennen.

## Klasse 3: Unvollständig oder überzogen

**3.1 Wien § 5 Abs 3 und § 16 Abs 2: `befaehigung` sagt „nein“ bei Nachsicht und bei Ausbildung aus einem anderen Bundesland**
`WrTanzG/Betrieb.lean`, `befaehigung`. Die Nachsicht von der Tanzlehrprüfung „ist zu erteilen“; im Wesentlichen entsprechende Ausbildungen anderer
Länder sind gleichgestellt. Beides hat keine Eingabe, das Ergebnis ist `false`.
Vorschlag: zwei Eingaben (Nachsicht erteilt; gleichgestellter Nachweis) oder `false` als „nach § 5 Abs 1 nicht nachgewiesen“ ausweisen.

**3.2 Wien § 12 Abs 5: Die Prognose fehlt**
`zeitweiseUntersagbar`. Die Untersagung auf Zeit setzt voraus, dass „erwartet werden kann, dass diese Maßnahme ausreicht“. Die Funktion gibt für
Z 4, Z 5, Abs 3 ohne diese Wertung `true`.
Vorschlag: `Wertung` als zweite Eingabe (wie `absehenZulaessig`).

**3.3 Wien § 29 Abs 3: Die Voraussetzung „Geschäftsführer rechtswirksam bestellt“ fehlt**
`befugteNebenGfVerantwortlich`. Ohne bestellten Geschäftsführer ist die Befugte selbst verantwortlich; `false false` liefert dennoch `some false`.
Vorschlag: Eingabe `gfBestellt`; ohne Bestellung `true`.

**3.4 OÖ § 13 Abs 1 Z 1, 2 und 4 sind nicht modelliert, werden aber als Befund behauptet**
`OoeTanzG/Betrieb.lean`, erster Befund (`standort_nur_mitteilung`), `frage_ooe_umzug`, Modultabelle, „Nicht modelliert“. Die unterbliebene
Mitteilung als Verwaltungsübertretung beweist kein Satz; nur Z 3 und Abs 2 sind modelliert, und „Nicht modelliert“ nennt nur „§ 13 Abs 2 im
Übrigen“.
Vorschlag: kleine Funktion für Z 2 mit Satz, Z 1 und Z 4 unter „Nicht modelliert“.

**3.5 OÖ § 10 Abs 2 fehlt in der Antwort an die Witwe**
`frage_ooe_witwe`. „Ja, solange …“ übergeht, dass die Inhaberin bzw. der Inhaber rechtsgültig anderes verfügt haben kann und dass mehrere
Berechtigte das Recht gemeinschaftlich haben.
Vorschlag: beides in der Antwort als nicht geprüft nennen.

**3.6 Stmk § 14 Abs 1: Die Antwort setzt voraus, dass die Berechtigung der GmbH entstanden ist**
`frage_stmk_umgruendung`. „Am 1. Dezember besteht sie noch“ gilt nur, wenn die GmbH die Voraussetzungen erfüllt (etwa einen Geschäftsführer nach
§ 9), denn erst dann entsteht die Berechtigung (`umgruendungEntsteht`).
Vorschlag: in Frage oder Antwort „vorausgesetzt, die GmbH erfüllt die Voraussetzungen“.

**3.7 Stmk § 15 Abs 5 Z 1: Das dritte Ende fehlt**
`Ereignis.einantwortungOderUebernahme`, `endetMit`, `entstehtMit`. Z 1 nennt neben Einantwortung und Übernahme auch die „Verständigung der Erben
und Noterben, dass eine Verlassenschaftsabhandlung von Amts wegen nicht eingeleitet wird“.
Vorschlag: eigenes Ereignis oder Name und Docstring, die alle drei umfassen.

**3.8 OÖ § 9 Abs 2: § 7 Abs 1 und 2 „gelten sinngemäß“ ist nicht übernommen**
`stellvertretungWirksam`. Untersagt die Landesregierung die Stellvertretung (§ 7 Abs 2 sinngemäß), bleibt das Ergebnis `true`.
Vorschlag: Eingabe `nichtUntersagt` und Beispiel.

**3.9 Docstring von `absehen_nur_insolvenz` sagt mehr als der Satz**
Der Satz zeigt nur `absehenZulaessig g false w ≠ .ja`. „bei Gründen außerhalb von Z 2 und Z 3 nie“ ist nicht allgemein bewiesen (nur das Beispiel
Z 6), „und ohne entschiedene Voraussetzung“ passt nicht zur Aussage.
Vorschlag: zweiter Satz über alle anderen Gründe; Docstring kürzen.

## Klasse 4: Kleinere Unschärfen

* **4.1** Wien, „Nicht modelliert“: § 11 Abs 3 (Frist `standort`) und § 14 Abs 2 (Frist `eignung`) stehen dort, sind aber gerechnet; § 12 Abs 1
  (Erlöschen, im Modultitel genannt) fehlt in beiden Listen; in der Modultabelle fehlt § 11. Stmk: § 3 Abs 3 Satz 1 (Aufenthaltsrecht) ist weder
  gerechnet noch als nicht modelliert genannt.
* **4.2** Wien, `fassung_grenze`: „ein am 4. 3. 2025 eingeleitetes (also am 5. 3. anhängiges) Verfahren“; aus der Einleitung folgt die Anhängigkeit
  nicht. Vorschlag: Eingabe und Docstring als „am 5. 3. 2025 anhängig, wenn vorher eingeleitet und nicht erledigt“.
* **4.3** Wien, `verurteilung_des_traegers_allein`: Die Verurteilung des Rechtsträgers hat keine Eingabe; der Satz zeigt nur `false []`. Stmk,
  zweiter Befund: Die Überschrift „Kein Verlust bei Nichtanzeige, aber Ende der Berechtigung“ widerspricht sich; „sie entsteht vorher mit der
  Eintragung“ ohne „wenn die Voraussetzungen erfüllt sind“.
* **4.4** Stmk, Kopf: „§ 26a … enthält keine Regel“ stimmt nicht (personenbezogene Bezeichnungen, Pflicht der Landesorgane); besser „keine Regel zu
  den modellierten Stellen“. „§ 12 seit 26. November 2016, § 27a“: § 27a nennt nur § 12 Abs 2.
* **4.5** Stmk § 1 Abs 2 Z 1: Ob „die nicht zu den Gesellschaftstänzen gehören“ auch die künstlerischen Tänze oder nur Bühnen- und Ausdruckstänze
  einschränkt, ist eine nicht genannte Lesart (`erfasst`). `gfBestellbar` lässt `.organ` und `.vollhaftend` auch für eine natürliche Inhaberin zu.
* **4.6** `uebertragbar` ist eine Konstante, beide `alteBewilligung` sind Identitäten, `StmkTanzG.Betrieb.Endigung` wird nirgends verwendet.
  Wien `eignungsfeststellungNoetig` lässt den Zusatz „in gewerblichen Betriebsanlagen oder in Veranstaltungsstätten“ weg.
* **4.7** Satznamen doppelt: `strafrahmen_werte` (Wien, OÖ), `uebergang_grenze` (OÖ, Stmk); AGENTS verlangt projektweit eindeutige Namen.

## Erledigung

| Befund | Erledigung |
|---|---|
| 2.1 | `entziehungsgrundWegenPerson` und `unzuverlaessig_ist_entziehungsgrund`: nur noch Entziehungsgrund, Absehen nach § 12 Abs 4 genannt (auch im Befund). |
| 2.2 | `bescheinigungAktuell` mit Eingabe `ersatz`; für die behördliche Bescheinigung nach Ablauf `offen`; Lesart im Kopf. |
| 2.3 | `ausschlussRechtstraeger` ersetzt durch `ausschluss` mit `eigenerGrund` (Abs 1), Personen (Abs 2) und anderem Rechtsträger (Abs 3). |
| 3.1 | `befaehigung` dreiwertig mit Nachsicht (`offen`); gleichgestellte Ausbildung nach § 16 Abs 2 genannt. |
| 3.2 | `zeitweiseUntersagbar` mit Prognose nach § 12 Abs 5. |
| 3.3 | `verantwortlich` mit Eingabe `gfBestellt` und eigenem Ergebnistyp. |
| 3.4 | `mitteilungUnterlassen` (§ 13 Abs 1 Z 2) neu; Z 1 und Z 4 unter „Nicht modelliert“. |
| 3.5 | Antwort zu `frage_ooe_witwe` nennt § 10 Abs 2. |
| 3.6 | Antwort zu `frage_stmk_umgruendung` nennt die Voraussetzung. |
| 3.7 | `Ereignis` und `endeVerlassenschaft` mit allen drei Fällen des § 15 Abs 5 Z 1. |
| 3.8 | `stellvertretungWirksam` mit `untersagt` (`offen`). |
| 3.9 | Docstring gekürzt, `absehen_nur_z2_z3` bewiesen. |
| 4.1 | Listen „Nicht modelliert“ und Modultabelle (Wien § 11) berichtigt. |
| 4.2 | `verfahrenAltesRecht` mit Erledigungstag. |
| 4.3 | Satz umbenannt (`traeger_nur_insolvenz_und_personen`), Befund zur Umgründung mit Voraussetzung. |
| 4.4 | Kopf zu §§ 26a und 12 berichtigt. |
| 4.5 | Lesart zu § 1 Abs 2 Z 1 genannt; `gfBestellbar` kennt den Inhaber (`Traeger`). |
| 4.6 | Konstante, Identitäten und `Endigung` entfernt; § 14 Abs 6 mit Betriebsanlage oder Veranstaltungsstätte als Eingabe. |
| 4.7 | Doppelte Satznamen mit Landeskürzel versehen. |
