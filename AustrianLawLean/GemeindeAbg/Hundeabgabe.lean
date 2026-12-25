import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

/-!
# Hundeabgabe der Gemeinden in den Ländern außer Wien (Landesrecht, Rahmen der Gemeindeabgabe)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`). Die Fassung ab 1. Jänner 2027
(Abruf mit `--datum 2027-01-01`, Vergleich der Dokumente und ihrer Inkrafttretensdaten) ist bei allen gelesenen Hundeabgabegesetzen gleich: keine kundgemachte Änderung.
Wien ist `HAG.Hundeabgabe` (nicht verändert; das Modell gibt für Wien nur `anderesModul` zurück).
Rechtsgrundlage der Ermächtigung der Gemeinden ist § 17 Abs 3 Z 2 FAG 2024 (`NOR40258545`): Die Gemeinden werden ermächtigt, „vorbehaltlich weitergehender Ermächtigung durch die Landesgesetzgebung“ Abgaben „ohne Rücksicht auf ihre Höhe“ auszuschreiben „für das Halten von Hunden, die nicht als Wachhunde, Assistenzhunde gemäß § 39a des Bundesbehindertengesetzes, BGBl. Nr. 283/1990, oder in Ausübung eines Berufes oder Erwerbes gehalten werden“; die Länder regeln im Landesgesetz den Rahmen, die Gemeinde setzt den Satz **durch Verordnung oder Beschluss**. Der Satz ist deshalb im Modell eine **Eingabe**.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Burgenland | Hundeabgabegesetz, §§ 1 bis 3, 5, 6 | `LBG40010222`, `LBG40002063`, `LBG40009913`, `LBG12000348`, `LBG12000349` |
| Kärnten | Hundeabgabengesetz (K-HAG), §§ 2, 4, 5, 8, 9 | `LKT40020049`, `LKT12000231`, `LKT12000232`, `LKT12000235`, `LKT12000236` |
| Niederösterreich | Hundeabgabegesetz 1979, §§ 2 bis 6 | `LNO40004076`, `LNO40004077`, `LNO40004078`, `LNO40004079`, `LNO40004080` |
| Oberösterreich | Oö. Hundehaltegesetz 2024, §§ 15 bis 17 | `LOO40025304`, `LOO40025305`, `LOO40025306` |
| Steiermark | Hundeabgabegesetz 2013, §§ 2, 4, 5, 6, 8, 9, 11 | `LST40015649`, `LST40000146`, `LST40032764`, `LST40000148`, `LST40000150`, `LST40000151`, `LST40000153` |
| Tirol | Hundesteuergesetz, §§ 1 bis 4 | `LTI40051381`, `LTI40005285`, `LTI40051382`, `LTI40005287` |
| Salzburg, Vorarlberg | **nicht gefunden** (siehe unten) | – |

Zitate (Wortlaut RIS):
* **Burgenland, § 2 Abs 1 (`LBG40002063`):** „Die Höhe der Abgabe setzt der Gemeinderat fest; sie darf für Nutzhunde nicht weniger als 7,20 Euro und nicht mehr als 14,50 Euro, für andere Hunde nicht weniger als 14,50 Euro im Jahr betragen.“
  § 3 (`LBG40009913`): „Der Hundeabgabe unterliegen unbeschadet der Vorschriften des § 1 Abs. 2 nicht: 1. Hunde unter 6 Wochen, 2. Hunde, die nachweislich zur Führung Blinder und zum Schutz hilfloser Personen (Invalider) verwendet werden, 3. Diensthunde der Bundespolizei, Zollorgane und des Bundesheeres, 4. Nutzhunde, die zur tiergestützten Therapie von Menschen verwendet werden und hiefür ausgebildet sind.“
  § 5 Abs 2 (`LBG12000348`): „Wird ein Hund erst während des Jahres erworben, so ist die Hundeabgabe von dem auf den Erwerbungstag folgenden Monatsersten an für die restliche Zeit des Jahres innerhalb von 30 Tagen zu entrichten.“
  § 6 Abs 1 (`LBG12000349`): Anzeige „binnen 2 Wochen“.
* **Kärnten, §§ 2 und 5 (`LKT40020049`, `LKT12000232`):** „Der auf Grund der Ermächtigung dieses Gesetzes ausgeschriebenen Abgabe unterliegt das Halten von Wachhunden und von Hunden, die in Ausübung eines Berufes oder Erwerbes gehalten werden.“
  „Die Ermächtigung dieses Gesetzes erstreckt sich nicht auf Assistenzhunde gemäß § 39a BBG sowie auf Wach- und Diensthunde der Bundespolizei, der Zollwache und des Bundesheeres.“ „Die Höhe der Abgabe im Sinne des § 2 Abs. 1 ist nicht begrenzt.“
  „darf für einen Hund jährlich 58 Euro nicht übersteigen“. § 9 Abs 1 (`LKT12000236`): Meldung „binnen einem Monat“. § 8 Abs 1 (`LKT12000235`): „jeweils am 15. Februar jedes Jahres fällig“.
* **Niederösterreich, §§ 2, 5 und 6 (`LNO40004076`, `LNO40004079`, `LNO40004080`):** „Die Hundeabgabe für Nutzhunde darf für einen Hund € 6,54 jährlich nicht übersteigen und kann für den ersten, zweiten, dritten und jeden weiteren Nutzhund gestaffelt festgesetzt werden.“
  „Die Hundeabgabe für Hunde mit erhöhtem Gefährdungspotential und auffällige Hunde im Sinne der §§ 2 und 3 NÖ Hundehaltegesetz muss mindestens das Zehnfache, für alle übrigen Hunde mindestens das Doppelte der für Nutzhunde festgesetzten Hundeabgabe betragen.“
  § 5 Abs 3: „Die Befreiung für das Halten anderer Hunde als der im § 3 lit.g und i bis n genannten Art von der Hundeabgabe ist unzulässig.“ Abs 5: „Nutzhunde gemäß § 3 lit.h bedürfen keiner Anerkennung durch die Abgabenbehörde und sind von der Hundeabgabe befreit.“
  § 6 Abs 4: „Tritt die Voraussetzung für das Entstehen der Abgabepflicht erst nach dem 30. November eines Kalenderjahres ein, so ist für dieses Kalenderjahr keine Hundeabgabe zu entrichten.“
* **Oberösterreich, §§ 15 bis 17 (`LOO40025304`, `LOO40025305`, `LOO40025306`):** „Die Hundeabgabe wird für das Haushaltsjahr eingehoben und vom Gemeinderat festgesetzt.“ „Das Ausmaß der Hundeabgabe für Wachhunde und Hunde, die zur Ausübung eines Berufs oder Erwerbs notwendig sind, darf höchstens 30 Euro betragen.“
  „Die Hundeabgabe ist für jeden Hund im vollen Jahresbetrag zu entrichten. Dies gilt auch dann, wenn die Haltereigenschaft nicht das ganze Haushaltsjahr über besteht.“ Befreit (§ 15 Abs 2): Diensthunde öffentlicher Wachen und Hunde für öffentliche Aufgaben, ausgebildete Assistenzhunde, Hunde konzessionierter Bewachungsunternehmen, Hunde in behördlich bewilligten Tierheimen.
* **Steiermark, §§ 2, 5, 6 und 9 (`LST40015649`, `LST40032764`, `LST40000148`, `LST40000151`):** „für den ersten Hund gemäß § 1 Abs. 1 jährlich mit mindestens E 60,00 und höchstens E 100,00“ und „für Hunde gemäß § 1 Abs. 2 und Jagdhunde jährlich mit höchstens E 30,00 je Hund“.
  „Für jeden weiteren unter die Regel der Z 1 fallenden Hund ist eine gestaffelte Abgabenfestsetzung zulässig. Dabei darf der in Z 1 angeführte Mindestbetrag unterschritten, der Höchstbetrag jedoch nicht überschritten werden.“
  „Eine Ermäßigung in Höhe von 50% der nach § 2 Abs. 1 festzusetzenden Abgabe ist für das Halten von Hunden gemäß § 1 Abs. 1 zu gewähren, mit denen eine Begleithundeprüfung, eine gleichwertige oder übergeordnete Prüfung“ bei einer anerkannten Hundeschule erfolgreich abgelegt wurde (§ 5 Abs 3).
  § 6 Abs 1: „so erhöhen sich die gemäß § 2 festzusetzenden Abgaben auf das Zweifache“ (wenn ein Hundekundenachweis erforderlich ist und nicht vorgelegt wird); § 6 Abs 2: Dem Nachweis „ist die Bestätigung über die Absolvierung eines Kurses gemäß § 5 Abs. 3 mit der Maßgabe gleich zu halten“.
  § 9 Abs 2: „Weist die Hundehalterin/der Hundehalter anlässlich der Anmeldung nach, dass der Hund erst nach dem 30. September eines Kalenderjahres erworben wurde, so ist für dieses Jahr keine Hundeabgabe zu entrichten.“
* **Tirol, §§ 1 und 4 (`LTI40051381`, `LTI40005287`):** „Die Gemeinden werden ermächtigt, durch Beschluß des Gemeinderates für das Halten von Hunden, die als Wachhunde oder in Ausübung eines Berufes oder Erwerbes gehalten werden, eine Abgabe (Hundesteuer) nach den Bestimmungen dieses Gesetzes zu erheben.“
  „Die Abgabe kann bis zum Ausmaß von 45 Euro jährlich je Hund ausgeschrieben werden.“ Das Gesetz regelt andere Hunde nicht; § 1 Abs 2 verlangt, dass die Gemeinde zugleich die bundesgesetzliche Ermächtigung für die übrigen Hunde nutzt.

## Rechtsprechung

* VwGH 10. 8. 2010, 2008/17/0092 (NÖ Hundeabgabegesetz 1979 § 3): Rechtssatz: »Die Aufzählung in § 3 NÖ Hundeabgabegesetz 1979 ist nur eine demonstrative.« Die Abgrenzung des Wachhundes folgt einer »sich von der üblicherweise bestehenden Gefahrensituation unterscheidende[n] Sondersituation«; ein Gebäude innerhalb einer Siedlung schließt die Anerkennung nicht von vornherein aus. Das Modell prüft die Nutzhundeigenschaft nicht (sie ist Eingabe `Art.nutzhund`).
* VwGH 27. 5. 2008, 2006/17/0137 (derselbe Bereich): Wertgegenstände in einem vermieteten Gebäudeteil begründen keinen Wachhund; ein Anstieg von Einbruchsdiebstählen in der Region ändert daran nichts (Rechtssatz). Keine Zahlen, deshalb **kein Praxisfall**.
* VwGH 30. 9. 2025, Ra 2025/13/0051 (Oö. Hundehaltegesetz 2002, Hundeabgabeordnung Linz): Zur Meldepflicht des § 2 Abs 1: Da juristische Personen keinen Hauptwohnsitz haben, »zielt diese ebenfalls lediglich an eine „Person“ gerichtete Bestimmung offenkundig nicht auf juristische Personen ab« (Rechtssatz). Das Oö. Hundehaltegesetz 2024 ist im RIS-Stand von heute die Rechtsgrundlage; die Entscheidung betrifft das Gesetz 2002 und ist nur Hinweis.
* VfGH 2. 10. 1998, V126/97 (Hundeabgabeverordnung der Marktgemeinde Hard, FAG 1997 § 15 Abs 3 Z 3): Verordnung der Gemeinde, Rechtssatz zu Art 18 Abs 2 B-VG; nicht im Einzelnen gelesen.
* Eine gefestigte Rechtsprechung mit Zahlen zu den Sätzen liegt nicht vor. **Kein Praxisfall** (genannt in der Paketdatei unter `offen`).

## Befunde

* **Kein Landesgesetz gefunden für Salzburg und Vorarlberg.** Suche im RIS (Landesrecht, geltende Fassung am 7. Dezember 2026) nach den Titelwörtern und Suchworten „Hundeabgabe“, „Hundesteuer“, „Hunde“, „Hundehalter“, „Hundemarke“ und in der Landesgesetzblattsuche: in Salzburg nur Landessicherheitsgesetz, Jagdgesetz und eine Verordnung über gefährliche Hunde, in Vorarlberg nur Landes-Sicherheitsgesetz, Jagdgesetz und eine Kampfhunde-Verordnung.
  Das heißt: **nicht gefunden, nicht „gibt es nicht“**. Die Gemeinden können sich unmittelbar auf § 17 Abs 3 Z 2 FAG 2024 stützen (freies Beschlussrecht „ohne Rücksicht auf ihre Höhe“); ihre Verordnungen sind im Modell nicht gelesen (`Ergebnis.keinLandesgesetzGefunden`).
  Zur Orientierung, nicht modelliert: Die Stadt Salzburg hat im RIS-Gemeinderecht eine Hundesteuerordnung (`GEMRE_SA_50101_MA_4_03_Hundesteuerordnung`, konsolidierte Fassung vom 15. 12. 2021) mit 50 Euro für den ersten, 90 Euro für den zweiten und 120 Euro für jeden weiteren Hund im Jahr (§ 3 Abs 1). Für Vorarlberg lieferte die Suche im Gemeinderecht einen Serverfehler (nicht ausgewertet).
* **Kärnten: Der Satz für gewöhnliche Hunde ist nicht begrenzt, die 58 Euro gelten nur für Wach- und Berufshunde** (§ 5 Abs 1 und 2, `ktn_gewoehnlich_unbegrenzt`, `ktn_nutz_grenze`); die frühere Zeile der Übersicht nannte nur die 58 Euro.
* **Niederösterreich: Mindestsätze statt Höchstsätze.** Für Nutzhunde gilt ein Höchstbetrag (6,54 Euro), für auffällige Hunde das mindestens Zehnfache und für alle übrigen Hunde das mindestens Doppelte des Nutzhundesatzes; ein Höchstbetrag für gewöhnliche Hunde steht im Wortlaut nicht (`noe_mindestsaetze`).
* **Steiermark: der erste Hund mindestens 60 und höchstens 100 Euro, weitere Hunde dürfen unter 60 Euro bleiben, nie über 100 Euro** (`stmk_weitere_hunde`); **Jagdhunde** nennt § 2 neben den Wach- und Nutzhunden mit höchstens 30 Euro, das Modell bildet sie als `Art.nutzhund` ab (in den anderen Ländern nennt der Wortlaut den Jagdhund nicht); 50 vH Ermäßigung bei bestandener Begleithundeprüfung, doppelter Satz ohne Hundekundenachweis (`stmk_ermaessigung_erhoehung`).
* **Tirol: das Landesgesetz erfasst den Familienhund nicht** (nur Wach- und Berufshunde bis 45 Euro, `tirol_gewoehnlich_nicht_geregelt`).
* **Burgenland: Nutzhunde 7,20 bis 14,50 Euro, andere Hunde ab 14,50 Euro ohne Höchstbetrag; im Jahr des Erwerbs anteilig ab dem nächsten Monatsersten** (`bgld_rahmen`, `bgld_erwerbsjahr`).

* **Spannung (nicht geklärt): Landesgrenzen für gewöhnliche Hunde und das FAG.** § 17 Abs 3 Z 2 FAG 2024 ermächtigt die Gemeinden „ohne Rücksicht auf ihre Höhe“, „vorbehaltlich weitergehender Ermächtigung durch die Landesgesetzgebung“ (Wortlaut: eine Erweiterung durch das Land ist vorbehalten, von einer Einschränkung ist keine Rede). Die Landesgesetze setzen aber Grenzen für gewöhnliche Hunde (Burgenland Mindestbetrag 14,50 Euro, Niederösterreich Mindestvielfache, Steiermark Höchstbetrag 100 Euro). Das Modell wendet die Landesgrenzen als verbindlich an; ob das Land die Ermächtigung des Bundes einschränken kann, ist hier nicht entschieden.

**Annahmen:** (1) Beträge in Cent. (2) Der Satz `satz` ist der von der Gemeinde festgesetzte Jahresbetrag je Hund vor Ermäßigung und Erhöhung; der Rahmen gilt für diesen Satz (Lesart, in der Steiermark gilt die Verdoppelung nach § 6 Abs 1 danach).
(3) Die Steiermark ermäßigt um 50 vH (abgerundet auf ganze Cent, im Wortlaut ist keine Rundung geregelt). (4) Kärnten kennt außer den Hunden nach § 2 Abs 3 keine Befreiung im Landesgesetz (§ 6 erlaubt weitere Befreiungen durch Verordnung des Gemeinderates, nicht modelliert). (5) Ein behaupteter Befreiungsgrund ist **Eingabe**, das Modell prüft ihn nicht.
(6) Niederösterreich: Die Vielfachen beziehen sich auf den Nutzhundesatz der Gemeinde (`nutzsatz`, bei gestaffelten Nutzhundesätzen Lesart: der Satz des ersten Nutzhundes). (7) Tirol: Assistenzhunde sind ausgenommen, weil § 17 Abs 3 Z 2 FAG 2024 sie ausnimmt (Lesart; das Tiroler Gesetz nennt sie nicht).
(8) Im Erwerbsjahr (`imErwerbsjahr`): Burgenland rechnet je volle Monate ab dem Monatsersten nach dem Erwerb (abgerundet); Oberösterreich verlangt den vollen Jahresbetrag, solange der Gemeinderat keine Aliquotierung durch Verordnung festlegt (§ 17 Abs 3 dritter Satz; die Verordnung ist nicht modelliert); wo der Wortlaut den Betrag offen lässt (Kärnten, Niederösterreich, Steiermark), meldet das Modell `wortlautOffen`.

## Nicht modelliert

* Halter und Gesamtschuld, Fälligkeitstage (Burgenland Jänner, Kärnten 15. Februar, Niederösterreich 15. Februar, Oberösterreich 31. März, Steiermark 15. April), die Anmeldefrist im Burgenland (zwei Wochen, siehe `BgldLSG.Hundehaltung`), Anrechnung bei Ersatzhunden, Hundemarke, Strafen.
* Die Verordnungen der Gemeinden, die Befreiungen durch Verordnung (Kärnten § 6), die Halbierung für Wachhunde im Burgenland (§ 2 Abs 4), Zuchtbegünstigung (Steiermark § 5 Abs 1 und 2), Aliquotierung nach Verordnung (Oberösterreich § 17 Abs 3), die Unterscheidung der einzelnen Nutzhundearten (in der Steiermark gilt der Jagdhund als Nutzhund, siehe `Art.nutzhund`).
* Wien ist ein eigenes Modul (`HAG.Hundeabgabe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Hundeabgabe der Gemeinden nach den Landesgesetzen von Burgenland, Kärnten, Niederösterreich, Oberösterreich, Steiermark und Tirol (Rahmen je Art des Hundes, Nutzhunde, Mindest- statt Höchstsätze in Niederösterreich, Ermäßigung und Erhöhung in der Steiermark, Befreiungsgründe, Erwerbsjahr); Salzburg und Vorarlberg: kein Landesgesetz gefunden; Wien: HAG; VwGH 2008/17/0092, 2006/17/0137, Ra 2025/13/0051 | `bgld_rahmen`, `ktn_gewoehnlich_unbegrenzt`, `ktn_nutz_grenze`, `noe_mindestsaetze`, `stmk_weitere_hunde`, `stmk_ermaessigung_erhoehung`, `tirol_gewoehnlich_nicht_geregelt`, `ooe_rahmen`, `bgld_erwerbsjahr`, `erwerbsjahr_stichtage`, `sechs_laender_zulaessig`

namespace AustrianLawLean.GemeindeAbg.Hundeabgabe

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Ab welchem Alter des Hundes die Abgabe anfällt. -/
inductive Alter where
  /-- Ab so vielen Wochen (jüngere Hunde sind befreit). -/
  | abWochen (n : Nat)
  /-- Erst bei mehr als so vielen Monaten. -/
  | ueberMonate (n : Nat)
  /-- Im gelesenen Landesgesetz kein Alter genannt. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- Das Alter des Hundes je Land (Burgenland § 3 Z 1: befreit „Hunde unter 6 Wochen“; Kärnten,
    Niederösterreich, Steiermark und Tirol: über drei Monate; Oberösterreich §§ 15 bis 17 nennen keines;
    Wien: `HAG.Hundeabgabe`; Salzburg und Vorarlberg: kein Landesgesetz gefunden). -/
def alterAbgabe : Land → Alter
  | .burgenland => .abWochen 6
  | .kaernten | .niederoesterreich | .steiermark | .tirol => .ueberMonate 3
  | .oberoesterreich | .salzburg | .vorarlberg | .wien => .nichtGenannt

/-- Steiermark § 11: Meldefrist zur Abgabe in Wochen. -/
def steiermarkMeldefristWochen : Nat := 4

/-- Kärnten § 9 Abs 1 K-HAG: Meldefrist zur Abgabe in Monaten. -/
def kaerntenMeldefristMonate : Nat := 1

/-- Die Art des Hundes für den Rahmen der Abgabe. -/
inductive Art where
  /-- Ein Hund, der weder Wachhund noch Berufs- oder Erwerbshund ist (der Familienhund). -/
  | gewoehnlich
  /-- Ein Wachhund oder ein in Ausübung eines Berufes oder Erwerbes gehaltener Hund (Nutzhund); in der Steiermark gehört auch der Jagdhund hierher (§ 2 Abs 1 Z 2: Hunde nach § 1 Abs 2 „und Jagdhunde“ höchstens 30 Euro), der Jagdhund ist dort als `nutzhund` einzugeben. -/
  | nutzhund
  /-- Ein Hund mit erhöhtem Gefährdungspotential oder ein auffälliger Hund (nur Niederösterreich unterscheidet ihn). -/
  | auffaellig
  deriving DecidableEq, Repr

/-- Ein Befreiungsgrund der gelesenen Landesgesetze (Auswahl nach Wortlaut, grob zusammengefasst). -/
inductive Grund where
  /-- Ausgebildeter Blindenführer- oder Schutzhund für hilflose Personen (und in Niederösterreich für Taube). -/
  | blindenOderHilflose
  /-- Ausgebildeter Assistenzhund (§ 39a BBG) oder Hund zur Kompensation einer Behinderung. -/
  | assistenz
  /-- Hund zur tiergestützten Therapie. -/
  | therapie
  /-- Diensthund der Bundespolizei, der Zollorgane (Zollwache) oder des Bundesheeres. -/
  | diensthundBund
  /-- Diensthund einer öffentlichen Wache oder Hund für sonstige öffentliche Aufgaben (Strafvollzug, öffentlich angestellte Wächter). -/
  | diensthundOeffentlich
  /-- Diensthund des beeideten Forst- und Jagdschutzpersonals. -/
  | forstJagdschutz
  /-- Hund eines konzessionierten Bewachungsunternehmens. -/
  | bewachungsunternehmen
  /-- Hund in einem behördlich bewilligten Tierheim (Niederösterreich: Anstalt eines Tierschutzvereins). -/
  | tierheim
  /-- Niederösterreich: Melde-, Sanitäts-, Schutz- und Fährtenhund mit Prüfung, Hund an wissenschaftlichen Instituten. -/
  | sonstigerNutzhundNoe
  /-- Wien: Rettungs-, Such- oder ähnlich eingesetzter Hund. -/
  | rettungshund
  /-- Wien: ab 2023 aus einem Wiener Tierheim übernommener Hund (drei Kalenderjahre). -/
  | tierheimUebernahme
  /-- Wien: Hund, den ein Tierschutzverein in Ausübung seines Zwecks übernommen hat. -/
  | tierschutzverein
  /-- Wien: zum Verkauf oder zur Zucht gehaltener Hund eines gewerblichen Tierhändlers. -/
  | tierhaendler
  /-- Wien: Hund der Stadt oder des Bundes für die öffentliche Verwaltung. -/
  | verwaltung
  /-- Wien: Befreiung aus Staatsverträgen oder Völkerrecht. -/
  | voelkerrecht
  deriving DecidableEq, Repr

/-- Der Rahmen für den Satz der Gemeinde: Mindestbetrag (0, wenn keiner genannt ist) und Höchstbetrag (`none`: nicht begrenzt), in Cent je Jahr. -/
structure Grenze where
  /-- Mindestbetrag in Cent (0: keine Mindestgrenze im Wortlaut). -/
  min : Nat
  /-- Höchstbetrag in Cent (`none`: der Wortlaut begrenzt den Satz nicht). -/
  max : Option Nat
  deriving DecidableEq, Repr

/-- Der Hund eines Halters. -/
structure Hund where
  /-- Art des Hundes. -/
  art : Art
  /-- Der wievielte Hund des Halters (1 für den ersten). -/
  nr : Nat
  /-- Behaupteter Befreiungsgrund (Eingabe, nicht geprüft). -/
  grund : Option Grund
  /-- Eine Begleithundeprüfung oder gleichwertige Prüfung (Steiermark § 5 Abs 3) ist bestanden und nachgewiesen. -/
  begleithundepruefung : Bool
  /-- Ein erforderlicher Hundekundenachweis kann bei der Meldung nicht vorgelegt werden (Steiermark § 6 Abs 1). -/
  hundekundenachweisFehlt : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis für einen Hund. -/
inductive Ergebnis where
  /-- Der Hund ist befreit. -/
  | befreit (weil : Grund)
  /-- Die Abgabe für das ganze Jahr in Cent. -/
  | betrag (cent : Nat)
  /-- Der Satz der Gemeinde liegt außerhalb des Rahmens des Landesgesetzes. -/
  | satzUnzulaessig
  /-- Das Landesgesetz regelt diese Art von Hund nicht (Tirol: der Familienhund); es gilt allein die Ermächtigung des FAG 2024. -/
  | nichtGeregelt
  /-- Kein Landesgesetz gefunden (Salzburg, Vorarlberg): **nicht gefunden, nicht „gibt es nicht“**. -/
  | keinLandesgesetzGefunden
  /-- Wien: `HAG.Hundeabgabe`. -/
  | anderesModul
  deriving DecidableEq, Repr

/-- Die Befreiungsgründe nach dem Wortlaut des Landesgesetzes. -/
def befreiungen : Land → List Grund
  | .burgenland => [.blindenOderHilflose, .diensthundBund, .therapie]
  | .kaernten => [.assistenz, .diensthundBund]
  | .niederoesterreich => [.blindenOderHilflose, .diensthundBund, .diensthundOeffentlich, .sonstigerNutzhundNoe, .tierheim]
  | .oberoesterreich => [.diensthundOeffentlich, .assistenz, .bewachungsunternehmen, .tierheim]
  | .steiermark => [.diensthundOeffentlich, .forstJagdschutz, .blindenOderHilflose, .assistenz, .therapie, .bewachungsunternehmen, .tierheim]
  | .tirol => [.assistenz]
  | .salzburg => []
  | .vorarlberg => []
  | .wien => []

/-- Der Rahmen für den Satz der Gemeinde je Land, Art und Nummer des Hundes; `nutz` ist der Nutzhundesatz der Gemeinde in Cent (nur Niederösterreich braucht ihn). `none`: das Landesgesetz regelt diesen Fall nicht. -/
def grenze (l : Land) (a : Art) (nr nutz : Nat) : Option Grenze :=
  match l, a with
  | .burgenland, .nutzhund => some ⟨720, some 1450⟩
  | .burgenland, _ => some ⟨1450, none⟩
  | .kaernten, .nutzhund => some ⟨0, some 5800⟩
  | .kaernten, _ => some ⟨0, none⟩
  | .niederoesterreich, .nutzhund => some ⟨0, some 654⟩
  | .niederoesterreich, .gewoehnlich => some ⟨2 * nutz, none⟩
  | .niederoesterreich, .auffaellig => some ⟨10 * nutz, none⟩
  | .oberoesterreich, .nutzhund => some ⟨0, some 3000⟩
  | .oberoesterreich, _ => some ⟨0, none⟩
  | .steiermark, .nutzhund => some ⟨0, some 3000⟩
  | .steiermark, _ => if nr ≤ 1 then some ⟨6000, some 10000⟩ else some ⟨0, some 10000⟩
  | .tirol, .nutzhund => some ⟨0, some 4500⟩
  | .tirol, _ => none
  | _, _ => none

/-- Liegt der Satz im Rahmen? -/
def imRahmen (g : Grenze) (satz : Nat) : Bool :=
  decide (g.min ≤ satz) && (match g.max with | none => true | some m => decide (satz ≤ m))

/-- Die Abgabe nach Ermäßigung und Erhöhung: nur in der Steiermark für gewöhnliche Hunde (50 vH bei Prüfung, sonst doppelt, wenn der Hundekundenachweis fehlt; die Prüfung steht dem Nachweis gleich). -/
def nachAnpassung (l : Land) (h : Hund) (satz : Nat) : Nat :=
  match l, h.art with
  | .steiermark, .nutzhund => satz
  | .steiermark, _ => if h.begleithundepruefung then satz / 2 else if h.hundekundenachweisFehlt then 2 * satz else satz
  | _, _ => satz

/-- Die Abgabe für einen Hund bei dem Satz der Gemeinde (`satz`) und dem Nutzhundesatz (`nutz`, nur Niederösterreich), Beträge in Cent je Jahr. -/
def abgabe (l : Land) (h : Hund) (nutz satz : Nat) : Ergebnis :=
  match l with
  | .wien => .anderesModul
  | .salzburg => .keinLandesgesetzGefunden
  | .vorarlberg => .keinLandesgesetzGefunden
  | _ =>
    match h.grund with
    | some g =>
      if (befreiungen l).contains g then .befreit g
      else
        match grenze l h.art h.nr nutz with
        | none => .nichtGeregelt
        | some r => if imRahmen r satz then .betrag (nachAnpassung l h satz) else .satzUnzulaessig
    | none =>
      match grenze l h.art h.nr nutz with
      | none => .nichtGeregelt
      | some r => if imRahmen r satz then .betrag (nachAnpassung l h satz) else .satzUnzulaessig

/-- Was im Jahr des Erwerbs zu zahlen ist (Erwerb im Monat `m`, 1 bis 12). -/
inductive Erwerbsjahr where
  /-- Betrag in Cent nach dem Wortlaut. -/
  | betrag (cent : Nat)
  /-- Keine Abgabe für das Jahr (Stichtag überschritten). -/
  | keineAbgabe
  /-- Der Wortlaut lässt die Berechnung offen oder das Land ist nicht erfasst. -/
  | wortlautOffen
  deriving DecidableEq, Repr

/-- Die Abgabe im Jahr des Erwerbs bei einem Jahresbetrag `j` (Oberösterreich: ohne Aliquotierungsverordnung der Gemeinde, § 17 Abs 3). -/
def imErwerbsjahr (l : Land) (m j : Nat) : Erwerbsjahr :=
  match l with
  | .burgenland => .betrag (j * (12 - m) / 12)
  | .oberoesterreich => .betrag j
  | .niederoesterreich => if 12 ≤ m then .keineAbgabe else .wortlautOffen
  | .steiermark => if 10 ≤ m then .keineAbgabe else .wortlautOffen
  | _ => .wortlautOffen

/-! ## Der Rahmen der Länder -/

/-- Ein gewöhnlicher Hund, der erste, ohne Befreiung und ohne Prüfung. -/
def familienhund : Hund := ⟨.gewoehnlich, 1, none, false, false⟩

/-- Ein Nutzhund (Wachhund oder Berufs- oder Erwerbshund). -/
def nutzhund : Hund := ⟨.nutzhund, 1, none, false, false⟩

/-- Burgenland: Nutzhunde 7,20 bis 14,50 Euro, andere Hunde mindestens 14,50 Euro; die Grenzen selbst sind zulässig, eins darunter oder darüber nicht (Nutzhund), kein Höchstbetrag bei anderen Hunden. -/
theorem bgld_rahmen :
    abgabe .burgenland nutzhund 0 720 = .betrag 720 ∧ abgabe .burgenland nutzhund 0 719 = .satzUnzulaessig ∧
    abgabe .burgenland nutzhund 0 1450 = .betrag 1450 ∧ abgabe .burgenland nutzhund 0 1451 = .satzUnzulaessig ∧
    abgabe .burgenland familienhund 0 1449 = .satzUnzulaessig ∧ abgabe .burgenland familienhund 0 1450 = .betrag 1450 ∧
    abgabe .burgenland familienhund 0 100000 = .betrag 100000 := by decide

/-- Kärnten: Für gewöhnliche Hunde ist die Höhe „nicht begrenzt“ (§ 5 Abs 1). -/
theorem ktn_gewoehnlich_unbegrenzt (satz : Nat) : abgabe .kaernten familienhund 0 satz = .betrag satz := by
  simp [abgabe, grenze, imRahmen, familienhund, nachAnpassung]

/-- Kärnten: Wach- und Berufshunde höchstens 58 Euro. -/
theorem ktn_nutz_grenze :
    abgabe .kaernten nutzhund 0 5800 = .betrag 5800 ∧ abgabe .kaernten nutzhund 0 5801 = .satzUnzulaessig := by decide

/-- Niederösterreich: Nutzhunde höchstens 6,54 Euro; bei einem Nutzhundesatz von 6 Euro müssen gewöhnliche Hunde mindestens 12 Euro und auffällige Hunde mindestens 60 Euro zahlen, nach oben ist nichts begrenzt. -/
theorem noe_mindestsaetze :
    abgabe .niederoesterreich nutzhund 0 654 = .betrag 654 ∧ abgabe .niederoesterreich nutzhund 0 655 = .satzUnzulaessig ∧
    abgabe .niederoesterreich familienhund 600 1199 = .satzUnzulaessig ∧ abgabe .niederoesterreich familienhund 600 1200 = .betrag 1200 ∧
    abgabe .niederoesterreich familienhund 600 1000000 = .betrag 1000000 ∧
    abgabe .niederoesterreich ⟨.auffaellig, 1, none, false, false⟩ 600 5999 = .satzUnzulaessig ∧
    abgabe .niederoesterreich ⟨.auffaellig, 1, none, false, false⟩ 600 6000 = .betrag 6000 := by decide

/-- Niederösterreich: Je höher der Nutzhundesatz, desto höher der Mindestsatz für gewöhnliche Hunde (Monotonie der Grenze, Lesart: bezogen auf den Nutzhundesatz der Gemeinde). -/
theorem noe_mindestsatz_monoton {a b : Nat} (h : a ≤ b) :
    ∀ g1 g2, grenze .niederoesterreich .gewoehnlich 1 a = some g1 → grenze .niederoesterreich .gewoehnlich 1 b = some g2 → g1.min ≤ g2.min := by
  intro g1 g2 h1 h2
  simp [grenze] at h1 h2
  subst h1; subst h2
  show 2 * a ≤ 2 * b
  omega

/-- Steiermark: Der erste Hund 60 bis 100 Euro; weitere Hunde dürfen unter 60 Euro bleiben (staffelbar), nie über 100 Euro; Wach-, Nutz- und Jagdhunde höchstens 30 Euro. -/
theorem stmk_weitere_hunde :
    abgabe .steiermark familienhund 0 5999 = .satzUnzulaessig ∧ abgabe .steiermark familienhund 0 6000 = .betrag 6000 ∧
    abgabe .steiermark familienhund 0 10000 = .betrag 10000 ∧ abgabe .steiermark familienhund 0 10001 = .satzUnzulaessig ∧
    abgabe .steiermark { familienhund with nr := 2 } 0 3000 = .betrag 3000 ∧ abgabe .steiermark { familienhund with nr := 2 } 0 10001 = .satzUnzulaessig ∧
    abgabe .steiermark nutzhund 0 3000 = .betrag 3000 ∧ abgabe .steiermark nutzhund 0 3001 = .satzUnzulaessig := by decide

/-- Steiermark, Beispiele zu Ermäßigung und Erhöhung bei einem Satz von 80 Euro: mit Begleithundeprüfung 40 Euro, ohne Hundekundenachweis 160 Euro, mit Prüfung und ohne Nachweis 40 Euro (die Prüfung steht dem Nachweis gleich, § 6 Abs 2), Nutzhund ohne Anpassung. -/
theorem stmk_ermaessigung_erhoehung :
    abgabe .steiermark { familienhund with begleithundepruefung := true } 0 8000 = .betrag 4000 ∧
    abgabe .steiermark { familienhund with hundekundenachweisFehlt := true } 0 8000 = .betrag 16000 ∧
    abgabe .steiermark { familienhund with begleithundepruefung := true, hundekundenachweisFehlt := true } 0 8000 = .betrag 4000 ∧
    abgabe .steiermark { nutzhund with hundekundenachweisFehlt := true } 0 3000 = .betrag 3000 := by decide

/-- Tirol: Das Landesgesetz erfasst den gewöhnlichen Hund nicht; für Nutzhunde höchstens 45 Euro. -/
theorem tirol_gewoehnlich_nicht_geregelt :
    abgabe .tirol familienhund 0 5000 = .nichtGeregelt ∧ abgabe .tirol nutzhund 0 4500 = .betrag 4500 ∧ abgabe .tirol nutzhund 0 4501 = .satzUnzulaessig := by decide

/-- Oberösterreich: Wach- und Berufshunde höchstens 30 Euro, gewöhnliche Hunde unbegrenzt. -/
theorem ooe_rahmen :
    abgabe .oberoesterreich nutzhund 0 3000 = .betrag 3000 ∧ abgabe .oberoesterreich nutzhund 0 3001 = .satzUnzulaessig ∧
    abgabe .oberoesterreich familienhund 0 50000 = .betrag 50000 := by decide

/-! ## Befreiungen -/

/-- Wer einen Befreiungsgrund hat, den das Landesgesetz nennt, zahlt nichts, was auch der Satz der Gemeinde ist. -/
theorem befreit_zahlt_nichts (l : Land) (h : Hund) (g : Grund) (nutz satz : Nat)
    (hl : l ≠ .wien ∧ l ≠ .salzburg ∧ l ≠ .vorarlberg) (hg : h.grund = some g) (hb : g ∈ befreiungen l) :
    abgabe l h nutz satz = .befreit g := by
  obtain ⟨h1, h2, h3⟩ := hl
  cases l <;> simp_all [abgabe]

/-- Blindenführhund: In Burgenland, Niederösterreich und Steiermark nennt das Landesgesetz ihn ausdrücklich (befreit). In Kärnten, Oberösterreich und Tirol ist der ausgebildete Blindenführhund ein Assistenzhund nach § 39a BBG (Lesart des Modells, `Grund.assistenz`), der ausgenommen ist; ohne diese Einordnung wäre der Satz der Gemeinde zu zahlen. -/
theorem blindenhund_befreiung :
    abgabe .burgenland { familienhund with grund := some .blindenOderHilflose } 0 1450 = .befreit .blindenOderHilflose ∧
    abgabe .niederoesterreich { familienhund with grund := some .blindenOderHilflose } 600 1200 = .befreit .blindenOderHilflose ∧
    abgabe .steiermark { familienhund with grund := some .blindenOderHilflose } 0 8000 = .befreit .blindenOderHilflose ∧
    abgabe .kaernten { familienhund with grund := some .assistenz } 0 8000 = .befreit .assistenz ∧
    abgabe .oberoesterreich { familienhund with grund := some .assistenz } 0 8000 = .befreit .assistenz ∧
    abgabe .tirol { familienhund with grund := some .assistenz } 0 8000 = .befreit .assistenz ∧
    abgabe .kaernten { familienhund with grund := some .blindenOderHilflose } 0 8000 = .betrag 8000 := by decide

/-- Therapiehund: Burgenland und Steiermark befreien ihn ausdrücklich, Niederösterreich und Oberösterreich nicht. -/
theorem therapiehund_befreiung :
    abgabe .burgenland { familienhund with grund := some .therapie } 0 1450 = .befreit .therapie ∧
    abgabe .steiermark { familienhund with grund := some .therapie } 0 8000 = .befreit .therapie ∧
    abgabe .niederoesterreich { familienhund with grund := some .therapie } 600 1200 = .betrag 1200 ∧
    abgabe .oberoesterreich { familienhund with grund := some .therapie } 0 8000 = .betrag 8000 := by decide

/-- Der Diensthund der Bundespolizei ist in Burgenland, Kärnten und Niederösterreich ausgenommen. -/
theorem diensthund_bund :
    abgabe .burgenland { nutzhund with grund := some .diensthundBund } 0 720 = .befreit .diensthundBund ∧
    abgabe .kaernten { nutzhund with grund := some .diensthundBund } 0 5800 = .befreit .diensthundBund ∧
    abgabe .niederoesterreich { nutzhund with grund := some .diensthundBund } 0 654 = .befreit .diensthundBund := by decide

/-! ## Im Jahr des Erwerbs -/

/-- Burgenland: Erwerb im Juli, Jahresbetrag 14,50 Euro: anteilig fünf Zwölftel, 6,04 Euro (abgerundet; der Wortlaut regelt keine Rundung, Befund); Erwerb im Dezember: ein Zwölftel. -/
theorem bgld_erwerbsjahr :
    imErwerbsjahr .burgenland 7 1450 = .betrag 604 ∧ imErwerbsjahr .burgenland 12 1450 = .betrag 0 := by decide

/-- Oberösterreich: voller Jahresbetrag, auch bei kürzerer Haltung, solange der Gemeinderat keine Aliquotierung durch Verordnung festlegt (§ 17 Abs 3, die Verordnung ist nicht modelliert). Niederösterreich: nach dem 30. November keine Abgabe; Steiermark: nach dem 30. September keine Abgabe (bei Nachweis). -/
theorem erwerbsjahr_stichtage :
    imErwerbsjahr .oberoesterreich 12 3000 = .betrag 3000 ∧
    imErwerbsjahr .niederoesterreich 11 600 = .wortlautOffen ∧ imErwerbsjahr .niederoesterreich 12 600 = .keineAbgabe ∧
    imErwerbsjahr .steiermark 9 8000 = .wortlautOffen ∧ imErwerbsjahr .steiermark 10 8000 = .keineAbgabe := by decide

/-- Im Burgenland ist die Abgabe im Erwerbsjahr bei früherem Erwerb nicht kleiner (Monotonie in der Zeit: später im Jahr, weniger). -/
theorem bgld_erwerbsjahr_monoton {m n : Nat} (h : m ≤ n) (j : Nat) :
    imErwerbsjahr .burgenland n j = .betrag (j * (12 - n) / 12) ∧ j * (12 - n) / 12 ≤ j * (12 - m) / 12 := by
  refine ⟨rfl, ?_⟩
  exact Nat.div_le_div_right (Nat.mul_le_mul_left j (by omega))

/-! ## Nicht leer, ausgewiesen -/

/-- Salzburg und Vorarlberg: kein Landesgesetz gefunden, für jeden Hund (Definitionssatz, ausgewiesen). -/
theorem salzburg_vorarlberg_nicht_gefunden (h : Hund) (n s : Nat) :
    abgabe .salzburg h n s = .keinLandesgesetzGefunden ∧ abgabe .vorarlberg h n s = .keinLandesgesetzGefunden := ⟨rfl, rfl⟩

/-- Wien ist ein eigenes Modul (Definitionssatz, ausgewiesen). -/
theorem wien_anderes_modul (h : Hund) (n s : Nat) : abgabe .wien h n s = .anderesModul := rfl

/-- Nicht trivial: In den sechs Ländern mit Landesgesetz gibt es einen zulässigen Satz für Nutzhunde (Definitionssatz, ausgewiesen: Zahlenbeispiele der Tabelle). -/
theorem sechs_laender_zulaessig :
    (abgabe .burgenland nutzhund 0 1000 = .betrag 1000) ∧ (abgabe .kaernten nutzhund 0 1000 = .betrag 1000) ∧
    (abgabe .niederoesterreich nutzhund 0 600 = .betrag 600) ∧ (abgabe .oberoesterreich nutzhund 0 1000 = .betrag 1000) ∧
    (abgabe .steiermark nutzhund 0 1000 = .betrag 1000) ∧ (abgabe .tirol nutzhund 0 1000 = .betrag 1000) := by decide

end AustrianLawLean.GemeindeAbg.Hundeabgabe
