# Semantische Prüfung: Oö. SOHAG, Arbeitskraft, Sanktionen, Verfahren, Rückerstattung, Ersatz, Strafe (30. 12. 2026)

Geprüft: `SOHAG/Arbeitskraft.lean`, `SOHAG/Sanktionen.lean`, `SOHAG/Verfahren.lean`, `SOHAG/Rueckerstattung.lean`,
`Fragen/SozialhilfeOoe.lean` und die Kopfänderungen an `SOHAG/Richtsaetze.lean` und `Fragen/SozialhilfeOberoesterreich.lean`.

Vorgehen: Zuerst nur Normtexte, Fragentexte und Signaturen gelesen und Antworten und Grenztage selbst bestimmt, danach das
Modell. Zusätzlich im RIS gelesen: §§ 10, 11, 18, 20, 21, 26, 32, 34 Oö. SOHAG; VwGH-Rechtssätze zu §§ 12, 23, 24, 28;
Schluss des LGBl. Nr. 98/2025 (Art III hat nur zwei Absätze). Kein Build.

Die gerechneten Grenztage (§ 12 Z 3, § 19 Abs 3b, § 24 Abs 5, § 25, § 28 Abs 1, § 33, § 35) stimmen mit der eigenen
Rechnung überein. Die zitierten VwGH-Rechtssätze sagen, was die Module ihnen zuschreiben.

## Klasse 1: falsches Ergebnis

### 1. Zurückweisung ohne angemessene Frist
`AustrianLawLean/SOHAG/Verfahren.lean:182`, `zurueckweisungZulaessig`.

§ 23 Abs 2 verlangt, dass die Person ihrer Pflicht „innerhalb angemessener Frist“ nicht nachkommt. Nach Abs 5 ist eine
angemessene Frist zu setzen, „die mindestens eine Woche betragen muss“. Der Doc-Kommentar nennt das, die Funktion hat dafür
keine Eingabe. `mitwirkungsfristMindestensEingehalten` steht daneben und wird nicht verwendet.

Gegenbeispiel: Frist drei Tage, keine Mitwirkung, Hinweis erteilt, Grundlage reicht nicht: `zurueckweisungZulaessig false true .nein = .ja`.

Vorschlag: Eingaben `fristTage : Nat` und `angemessen : Wertung := .offen`;
`und (ofBool (!mitgewirkt && nachweislichHingewiesen && mitwirkungsfristMindestensEingehalten fristTage)) (und angemessen (nicht grundlageReicht))`.

## Klasse 2: irreführend oder überzogen

### 2. „Von Ihnen als Kind kann das Land nichts verlangen“
`AustrianLawLean/Fragen/SozialhilfeOoe.lean:64`, `frage_kind_ersatz`; `SOHAG/Rueckerstattung.lean:187`, `angehoerigenErsatzVerboten`.

§ 31 Abs 2 schließt nur den Ersatz „nach Abs. 1“ (Unterhaltspflicht) aus. Nach § 32 Abs 1 sind auch Personen ersatzpflichtig,
„denen gegenüber die leistungsbeziehende Person Rechtsansprüche besitzt oder Leistungsrechte hat, die zur zumindest
teilweisen Bedarfsdeckung dienen hätten können“. Das kann ein Kind sein (etwa Ansprüche aus einem Übergabsvertrag).
Die Frage lautet allgemein, ob das Land die Kosten von Ihnen als Kind zurückverlangen kann. Die Antwort nennt nur das Erbe.
Der Satz „Nein, wegen Ihrer Unterhaltspflicht dürfen Sie …“ liest sich zudem verkehrt.

Vorschlag: „Nicht wegen Ihrer Unterhaltspflicht: Kinder dürfen dafür nicht herangezogen werden (§ 31 Abs 2). Anderes gilt,
wenn Sie erben (§ 30 Abs 3) oder Ihre Mutter gegen Sie eigene Ansprüche hatte, etwa aus einem Vertrag (§ 32).“
Im Docstring „nicht nach § 31 Abs 1“ ergänzen.

### 3. Einstellung nach Abs 3 Z 2 verlangt eine „weitere Pflichtverletzung“
`AustrianLawLean/SOHAG/Sanktionen.lean:175`, `folge`.

§ 19 Abs 3: „sind gänzlich einzustellen, … 2. bei einer bezugsberechtigten Person, der der Anspruch gemäß § 7 Abs. 4a bereits
für die Dauer von drei Monaten lediglich in Höhe von 50 % gewährt wurde.“ Eine weitere Verletzung kommt darin nicht vor, und
Annahme 2 begründet sie mit dem früheren „weiterhin“, das Z 2 nie hatte (Z 2 ist neu). Ergebnis heute:
`folge ⟨2026, 7, 1⟩ true false = .offen`, und mit `.nein` ebenfalls `.offen`, obwohl der Wortlaut bei Z 2 die Einstellung anordnet.
Abs 3a gilt nur für Abs 2 Z 3, mit Z 2 kann `ausbildungspflichtFall` also nichts zu tun haben.

Vorschlag: getrennte Eingaben `dreiMonateGekuerzt` (Z 1) und `dreiMonateNurHalb` (Z 2); Z 2 ergibt ab 1. Februar 2026
`.einstellung`. Für Z 1 die Lesart behalten, aber als Lesart mit Gegenlesart nennen (die neue Fassung hat „weiterhin“ gestrichen).

### 4. Ruhen ohne Blick auf § 7 Abs 7
`AustrianLawLean/SOHAG/Verfahren.lean:93`, `ruhtStationaer`.

§ 7 Abs 7 gibt Volljährigen, die in stationären Einrichtungen nach § 63 Oö. SHG 1998 oder § 12 Abs 2 Z 2 Oö. ChG untergebracht
sind, eine Leistung von 16 % für persönliche Bedürfnisse. § 17 Z 1 lässt „den Anspruch auf Leistungen … gemäß § 7“ bei einem
stationären Aufenthalt in einer Einrichtung nach diesen Gesetzen ruhen. Das Modell sagt für eine dauernd im Heim lebende Person
ab dem zweiten Monat sicher `true`. Damit bliebe für Abs 7 kaum ein Anwendungsfall; weder Kopf noch Docstring nennen das.

Vorschlag: Eingabe `leistungNachAbs7` (dann kein sicheres Ruhen: `Wertung` mit `.offen`) und ein Eintrag unter den Annahmen.

## Klasse 3: kleiner

### 5. § 12 Z 7 lit a ohne Bundesleistung ist sicher „nein“
`SOHAG/Arbeitskraft.lean:125`, `qualifizierung` (Annahme 3). Die RIS-Gliederung setzt „und eine … Geldleistung des Bundes
beziehen“ als Schlussteil der Z 7, das stützt die Lesart. Der Wortlaut spricht aber von „dieser Maßnahme“, und lit a nennt eine
Ausbildung, keine Maßnahme. Nach den Projektregeln: `.offen` für lit a ohne Bundesleistung, oder die Gegenlesart im Docstring
und ein Satz, der den Unterschied zeigt.

### 6. „jenem Elternteil“ ist keine Eingabe
`SOHAG/Arbeitskraft.lean:79`, `kinderbetreuung`. Eine Großmutter mit dem Kind im Haushalt bekäme `.ja`, wenn der Aufrufer nur
die vorhandenen Eingaben füllt. Eingabe `istElternteil` ergänzen oder im Docstring als vom Aufrufer geprüft nennen.

### 7. § 34 fehlt beim „nicht ausgeschlossen“
`SOHAG/Rueckerstattung.lean:171`, `ersatzAusgeschlossen`. Ein `false` betrifft nur § 30 Abs 2. § 34 Abs 1 (Gefährdung der
wirtschaftlichen Existenz) und Abs 5 (Nachsicht) können den Ersatz trotzdem ausschließen. Wie bei
`angehoerigenErsatzVerboten` dazuschreiben: „Ein `false` sagt nicht, dass Ersatz zu leisten ist (§ 34).“

### 8. Kostenklausel in § 17 Z 1 als feste Lesart
`SOHAG/Verfahren.lean:93`. „für dessen Kosten … aufkommt“ kann sich auch nur auf den Aufenthalt zur Rehabilitation oder
Gesundheitsvorsorge beziehen. Dann ruht der Anspruch im Spital auch ohne Kostenträger; das Modell sagt `false`. Lesart nennen
oder offen lassen.

### 9. Vor 2020 gewährte Leistungen und § 44 Abs 5
`SOHAG/Rueckerstattung.lean:140`, `rueckerstattung`. Der Docstring sagt, § 44 Abs 5 betreffe nur Leistungen nach dem früheren
Mindestsicherungsgesetz und sei nicht gerechnet. § 44 Abs 5 ordnet für solche Ansprüche auf Rückerstattung gerade „dieses
Landesgesetz“ an. `offen` ist vorsichtig, gehört aber unter „Nicht modelliert“ mit diesem Grund.

### 10. Sätze, die nur eine Definition entfalten, als Schlüsselsätze
`kinder_kein_unterhaltsersatz` (`rfl`) und `nie_unbefristet` (`rfl`) stehen in der Modultabelle und in den Befunden;
`ohne_tatbestand_nie_nein_sicher` entfaltet `ausnahme` und hat trotz des Namens keine Voraussetzung „ohne Tatbestand“.
Als ausgewiesen kennzeichnen und in der Tabelle andere Sätze nennen.

## Klasse 4: Text

* `Fragen/SozialhilfeOoe.lean:56` (`frage_versehen`): „genügt die fehlerhafte Angabe“ lässt „wesentlicher Tatsachen“ weg
  (§ 28 Abs 2 Z 2).
* `Fragen/SozialhilfeOoe.lean:43` (`frage_spital`): Die Antwort sagt auch „ruht im April und Mai“, der Satz beweist nur März.
* `SOHAG/Rueckerstattung.lean:38`: „der § 13 Abs 5“ ist schief (die Änderung des § 28 Abs 2 und der neue Inhalt des § 13 Abs 5).
  Der Satz zur COVID-19-Hemmung zerreißt den Abschnitt „Geltungsbeginn“.
* `SOHAG/Rueckerstattung.lean:73`: „§§ 13, 28 bis 35, 39“ nennt auch die nicht modellierten §§ 29, 32 und 34.
* `SOHAG/Sanktionen.lean:149`: `integrationProzent` ohne „schuldhaft“ (§ 19 Abs 5).
* `SOHAG/Sanktionen.lean:225`: „gleich wann die neue Verletzung liegt und der Bescheid ergeht“ gilt nur innerhalb der schon
  zuerkannten Leistung (steckt in der Eingabe `altGekuerzt`).
* `SOHAG/Verfahren.lean:119`: VwGH Ra 2023/10/0004 hält den Wortlaut des § 24 Abs 1 Satz 2 für nicht eindeutig und entscheidet
  nach den Materialien gegen unbefristete Bescheide. Das ist ein Kandidat für `## Spannungen`.

## Offene Quellenfragen

Die in der Vorbereitung offenen Texte (LGBl. Nr. 98/2025 Art III, frühere Fassungen der §§ 12, 19, 28) liegen vor; daraus folgt
keine Änderung eines Ergebnisses. Die §§ 10, 11 und 18 ändern, wie angenommen, keines der modellierten Ergebnisse. Die
§§ 32 und 34 wirken auf die Funde 2 und 7.

## Erledigung

| Fund | Maßnahme |
| --- | --- |
| 1 (Zurückweisung ohne Frist) | Behoben: `zurueckweisungZulaessig` hat `fristTage` und `angemessen`; unter sieben Tagen `nein`, Beispiele mit drei und sieben Tagen. |
| 2 (Ersatz vom Kind) | Behoben: Frage und Doc-Kommentar von `angehoerigenErsatzVerboten` sagen „wegen der Unterhaltspflicht“ (§ 31 Abs 1) und nennen § 32 Abs 1 und § 30 Abs 3. |
| 3 (§ 19 Abs 3 Z 2) | Behoben: `folge` hat getrennte Eingaben für Z 1 und Z 2; Z 2 führt ohne weitere Verletzung zur Einstellung, zusammen mit dem Fall der Ausbildungspflicht allein `offen`; Z 1 mit weiterer Verletzung als Lesart benannt. |
| 4 (Pauschale nach § 7 Abs 7) | Behoben: `ruhtStationaer` ist dreiwertig, mit Eingabe `leistungNachAbs7` (`offen`). |
| 5 (Z 7 lit a ohne Bundesleistung) | Behoben: `offen` statt `nein`, Lesart in den Annahmen, Beispiel. |
| 6 („jenem Elternteil“) | Behoben: Eingabe `istElternteil`, Beispiel. |
| 7 (§ 30 Abs 2, Vorbehalt § 34) | Behoben: Doc-Kommentar nennt § 34 Abs 1 und 5. |
| 8 („für dessen Kosten“) | Behoben: Trägt keine Stelle die Kosten, ist das Ergebnis `offen`, als Lesart benannt. |
| 9 (§ 44 Abs 5) | Unter „Nicht modelliert“ mit Grund geführt, Doc-Kommentar berichtigt. |
| 10 (entfaltende Sätze) | `kinder_kein_unterhaltsersatz`, `nie_unbefristet`, `ohne_tatbestand_nie_nein_sicher` als ausgewiesen gekennzeichnet und aus Modultabelle und Befunden als Schlüsselsätze entfernt. |
| Klasse 4 | Frage „versehentlich“ nennt „wesentlicher Tatsachen“; Spitalfrage fragt nach März und April und beweist beides; „Geltungsbeginn“ neu gefasst; Modultabelle ohne §§ 29, 32, 34; „schuldhaft“ ergänzt; Reichweite „innerhalb der zuerkannten Leistung“; VwGH Ra 2023/10/0004 als Spannung geführt. |
