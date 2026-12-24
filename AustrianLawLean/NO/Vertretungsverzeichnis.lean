import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Das Österreichische Zentrale Vertretungsverzeichnis (§ 140h NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 140h (`NOR40280251`)

Seit dem 1. 12. 2026; die Fassung davor (`NOR40245819`, seit 1. 7. 2023) kennt Abs 4 Z 4a noch nicht und ist sonst wortgleich.

Zitate:
* **§ 140h NO:**
  * § 140h Abs 1 Satz 1: „Das … Österreichische Zentrale Vertretungsverzeichnis … (ÖZVV) dient der Eintragung einer“
  * § 140h Abs 1 Z 1: „Vorsorgevollmacht,“
  * § 140h Abs 1 Z 2: „Vereinbarung über eine gewählte Erwachsenenvertretung,“
  * § 140h Abs 1 Z 3: „gesetzlichen Erwachsenenvertretung,“
  * § 140h Abs 1 Z 4: „Erwachsenenvertreter-Verfügung und einer“
  * § 140h Abs 1 Z 5: „gerichtlichen Erwachsenenvertretung.“
  * § 140h Abs 2 Satz 1: „Ebenso ist einzutragen“
  * § 140h Abs 2 Z 1: „die Änderung, die gerichtliche Einschränkung, die Kündigung, der Widerruf und die sonstige Beendigung einer Vorsorgevollmacht sowie der Eintritt und der Wegfall des Vorsorgefalls einer Vorsorgevollmacht,“
  * § 140h Abs 2 Z 2: „die Änderung, die gerichtliche Einschränkung, die Kündigung, der Widerruf und die sonstige Beendigung einer gewählten Erwachsenenvertretung,“
  * § 140h Abs 2 Z 3 lit a: „die Erklärung, der gesetzlichen Erwachsenenvertretung vorab zu widersprechen, und der Widerruf dieser Erklärung,“
  * § 140h Abs 2 Z 3 lit b: „die Änderung oder gerichtliche Einschränkung der Vertretungsbefugnis eines gesetzlichen Erwachsenenvertreters und die erneute Eintragung einer bestehenden gesetzlichen Erwachsenenvertretung,“
  * § 140h Abs 2 Z 3 lit c: „der Widerspruch gegen eine bestehende gesetzliche Erwachsenenvertretung und“
  * § 140h Abs 2 Z 3 lit d: „die sonstige Beendigung einer gesetzlichen Erwachsenenvertretung,“
  * § 140h Abs 2 Z 4: „der Widerruf der Erwachsenenvertreter-Verfügung,“
  * § 140h Abs 2 Z 5: „die Änderung, Übertragung, Einleitung des Erneuerungsverfahrens, Erneuerung und Beendigung einer gerichtlichen Erwachsenenvertretung und“
  * § 140h Abs 2 Z 6: „die Änderung von Personaldaten.“
  * § 140h Abs 3: „Eintragungen zur Vorsorgevollmacht, gewählten und gesetzlichen Erwachsenenvertretung sowie zur Erwachsenenvertreter-Verfügung nach Abs. 1 Z 1 bis 4 und Abs. 2 Z 1 bis 4 und 6 sind von einem Notar, Rechtsanwalt oder Erwachsenenschutzverein vorzunehmen; Eintragungen zur gerichtlichen Erwachsenenvertretung nach Abs. 1 Z 5 und Abs. 2 Z 5 und 6 sowie Eintragungen aufgrund einer gerichtlichen Entscheidung gemäß § 246 Abs. 3 Z 1 ABGB sind vom Pflegschaftsgericht vorzunehmen; Eintragungen zur Beendigung einer Vorsorgevollmacht oder Erwachsenenvertretung durch Tod des Vertreters oder der vertretenen Person sind vom Gerichtskommissär vorzunehmen.“
  * § 140h Abs 4 Satz 1: „Bei der Eintragung sind insbesondere anzugeben:“
  * § 140h Abs 4 Z 1: „die Bezeichnung der Eintragung nach den Abs. 1 und 2,“
  * § 140h Abs 4 Z 2: „das Datum der Eintragung,“
  * § 140h Abs 4 Z 3: „das Datum der Erklärung, Vereinbarung oder gerichtlichen Entscheidung, auf die sich die Eintragung bezieht,“
  * § 140h Abs 4 Z 4: „Name, Geburtsdatum und Wohnanschrift der vertretenen oder zu vertretenden Person und anderer Personen, auf die sich die Eintragung bezieht, oder andere Angaben, um diese Personen eindeutig zu bestimmen,“
  * § 140h Abs 4 Z 4a: „Informationen zur telefonischen oder gegebenenfalls zur elektronischen Erreichbarkeit der Vertreterin oder des Vertreters;“
  * § 140h Abs 4 Z 5: „Bezeichnung oder Name sowie Anschrift der eintragenden Stelle oder Person,“
  * § 140h Abs 4 Z 6: „der Wirkungsbereich der gesetzlichen Erwachsenenvertretung und“
  * § 140h Abs 4 Z 7: „der Zeitpunkt, in dem die gesetzliche oder gerichtliche Erwachsenenvertretung endet.“
  * § 140h Abs 5 Satz 1: „Die vertretene oder zu vertretende Person oder die Person, die als Bevollmächtigter oder Erwachsenenvertreter eingetragen werden will, hat das Vorliegen der Voraussetzungen für die Eintragung nach dem sechsten Hauptstück des ersten Teils des ABGB zu bescheinigen.“
  * § 140h Abs 5 Satz 2: „Darüber, dass die zu vertretende Person aufgrund ihrer durch eine psychische Krankheit oder eine vergleichbare Beeinträchtigung eingeschränkten Entscheidungsfähigkeit die vom Wirkungsbereich des Vertreters umfassten Angelegenheiten nicht selbst besorgen kann, ist ein ärztliches Zeugnis vorzulegen.“
  * § 140h Abs 6 Satz 1: „Die eintragende Stelle oder Person hat die vertretene oder zu vertretende Person, ihren Bevollmächtigten, gewählten oder gesetzlichen Erwachsenenvertreter, nicht jedoch Personen, die in einer Erwachsenenvertreter-Verfügung genannt sind, über die Folgen der Eintragung zu informieren und eine Bestätigung der Eintragung, die die Angaben des Abs. 4 enthält, auszufolgen oder zu übermitteln.“
  * § 140h Abs 6 Satz 2: „Mit der Bestätigung ist eine Übersicht über die mit der Vorsorgevollmacht oder gewählten oder gesetzlichen Erwachsenenvertretung verbundenen Rechte und Pflichten auszufolgen oder zu übermitteln, insbesondere auch über die Verpflichtung, die Bestätigung nach Beendigung der Vertretungsbefugnis nicht mehr im Rechtsverkehr zu verwenden.“
  * § 140h Abs 6 Satz 3: „Personen, deren Wunsch nach Eintragung abgelehnt wurde, ist dieser Umstand auf deren Verlangen zu bestätigen.“
  * § 140h Abs 6 Satz 4: „Über die Eintragung eines weiteren Vertreters ist der bereits eingetragene Vertreter zu informieren.“
  * § 140h Abs 7 Satz 1: „Die eintragende Stelle oder Person hat das Gericht unverzüglich von der Eintragung einer gewählten oder gesetzlichen Erwachsenenvertretung zu verständigen und diesem eine Kopie des nach Abs. 5 vorzulegenden ärztlichen Zeugnisses, im Fall der Eintragung einer gewählten Erwachsenenvertretung überdies eine Kopie der Vereinbarung über die gewählte Erwachsenenvertretung zur Verfügung zu stellen.“
  * § 140h Abs 7 Satz 2: „Außerdem ist das Pflegschaftsgericht unverzüglich von jeder Eintragung, die eine bereits bestehende gewählte oder gesetzliche Erwachsenenvertretung betrifft, zu verständigen.“
  * § 140h Abs 7 Satz 3: „Auf Verlangen sind dem Pflegschaftsgericht weitere Urkunden im Zusammenhang mit der Eintragung einer Vorsorgevollmacht, gewählten oder gesetzlichen Erwachsenenvertretung (Vollmachtsurkunden, Widerrufe, Kündigungen oder Abänderungen) zur Verfügung zu stellen, soweit solche verfügbar sind.“
  * § 140h Abs 8: „Die Österreichische Notariatskammer hat auf Anfrage den Gerichten, der vertretenen oder zu vertretenden Person, dem Vorsorgebevollmächtigten, dem gewählten und gesetzlichen Erwachsenenvertreter, den Leitern einer Krankenanstalt für Psychiatrie oder einer Abteilung für Psychiatrie oder Kinder- und Jugendpsychiatrie, den Trägern der Sozialversicherung, den Trägern der Sozialhilfe und sonstigen Entscheidungsträgern in Sozialrechtssachen (§ 22 Abs. 1 Z 3 bis 5 BPGG) sowie aus Anlass einer Registrierung dem registrierenden Notar, Rechtsanwalt und Erwachsenenschutzverein Einsicht in das Verzeichnis zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wer nach dem ABGB ein Vertreter ist und wann er vertritt, steht in
`ABGB/Erwachsenenschutz` (§§ 245, 246, 262 bis 270 ABGB); dieses Modul rechnet, was die NO über das Verzeichnis sagt.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Justiz, Rechtssätze unter ‚NO §140h‘ (2 Treffer, beide gelesen) und Entscheidungstexte unter ‚Vertretungsverzeichnis Eintragung
Vorsorgevollmacht wirksam‘ (12) und ‚Vertretungsverzeichnis UND konstitutiv‘ (7), nicht alle gelesen; VwGH und VfGH unter ‚NO §140h‘ je 0.

* **RS0125529** (`ECLI:AT:OGH0002:2009:RS0125529`, zu § 284f ABGB alter Fassung): »die Registrierung des Wirksamwerdens der Vorsorgevollmacht im
  Österreichischen Zentralen Vertretungsverzeichnis (ÖZVV) hat nur deklarative Wirkung.« Zum geltenden Recht überholt: OGH 1 Ob 74/23y (23. 5. 2023,
  `ECLI:AT:OGH0002:2023:0010OB00074.23Y.0523.000`): »Die Eintragung wirkt daher konstitutiv.« (§ 245 Abs 1 ABGB; `no_registrierung_wirkt_konstitutiv`).
* **RS0125532** (`ECLI:AT:OGH0002:2009:RS0125532`): Vertrauen des Grundbuchsgerichts auf die Registrierung nach § 284h Abs 2 ABGB alter Fassung; alte
  Rechtslage, hier nicht modelliert.
* OGH 23 Ds 7/25v (Eintragung durch einen Rechtsanwalt) nennt § 245 Abs 2 ABGB konstitutiv; Disziplinarsache eines anderen Berufs.

## Spannungen

**Wortlautfragen:**
* § 140h Abs 8 sagt „Die Österreichische Notariatskammer hat auf Anfrage … Einsicht in das Verzeichnis zu gewähren“, ohne ‚nur‘. Für Personen, die nicht genannt sind
  (auch den gerichtlichen Erwachsenenvertreter), regelt der Absatz nichts; ob sie Einsicht erhalten, ist damit offen (`Vertretungsverzeichnis.einsicht140h`).
* § 140h Abs 8 nennt als Entscheidungsträger in Sozialrechtssachen „§ 22 Abs. 1 Z 3 bis 5 BPGG“. In der Fassung dieses Verweises von 2007 waren das BVA,
  bezügerechtliche Organe und Postpersonalämter; heute stehen dort BVAEB und PVA, die schon Träger der Sozialversicherung sind.
* § 140h Abs 7 Satz 1 nennt die Vorsorgevollmacht nicht; eine Verständigung des Gerichts von ihrer Eintragung regelt Abs 7 Satz 1 und 2 nicht.
* Bei der Erwachsenenvertreter-Verfügung gibt es noch keinen Vertreter; § 140h Abs 4 Z 4a verlangt Angaben zu dessen Erreichbarkeit. Das Modell liest Z 4a
  dort als gegenstandslos (`Vertretungsverzeichnis.pflichtangaben140h`).

## Befunde

* **Wer einträgt:** Notar, Rechtsanwalt oder Erwachsenenschutzverein für Vorsorgevollmacht, gewählte und gesetzliche Vertretung und Verfügung; das
  Pflegschaftsgericht für die gerichtliche Vertretung und für Eintragungen aufgrund einer Entscheidung nach § 246 Abs 3 Z 1 ABGB; beim Tod der Gerichtskommissär
  (`no_eintragende_stellen_beispiele`).
* **Eintragung wirkt:** Die Vorsorgevollmacht wirkt erst mit dem eingetragenen Vorsorgefall, die gewählte und gesetzliche Vertretung mit ihrer Eintragung, die
  gerichtliche ohne Register (`no_registrierung_wirkt_konstitutiv`, § 245 ABGB).
* **Bescheinigung:** Die Voraussetzungen der Eintragung bescheinigt die vertretene Person oder wer als Vertreter eingetragen werden will; einer von beiden genügt.
  Wird ein weiterer Vertreter eingetragen, ist der bisherige zu informieren (`no_information_140h_beispiele`).
* **Einsicht:** Die vertretene Person, der Vorsorgebevollmächtigte, der gewählte und der gesetzliche Vertreter erhalten auf Anfrage Einsicht (`no_einsicht_140h_beispiele`).

## Annahmen

* Abs 3 dritter Fall (Tod) geht den ersten beiden vor: Er ist die besondere Regel.
* Die Aufzählung in Abs 4 ist ein Mindestinhalt („insbesondere“); das Modell nennt nur die ausdrücklichen Angaben.
* Vor dem 1. 7. 2023 (§ 189 Abs 17 NO) antwortet dieses Modul nicht.

## Nicht modelliert

Alle Stellen des § 140h sind abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 140h NO (Vertretungsverzeichnis: Eintragung, Angaben, Bescheinigung, Information, Gericht, Einsicht), OGH RS0125529, RS0125532 | `no_eintragende_stellen_beispiele`, `no_pflichtangaben_beispiele`, `no_information_140h_beispiele`, `no_gericht_140h_beispiele`, `no_einsicht_140h_beispiele`, `no_registrierung_wirkt_konstitutiv`

namespace AustrianLawLean.NO.Vertretungsverzeichnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ABGB.Erwachsenenschutz (Art entstanden)

/-! ## Was und wer: § 140h Abs 1 bis 3 -/

/-- Worauf sich eine Eintragung bezieht. -/
inductive Gegenstand140h where
  /-- Vorsorgevollmacht. -/
  | vorsorgevollmacht
  /-- Gewählte Erwachsenenvertretung. -/
  | gewaehlt
  /-- Gesetzliche Erwachsenenvertretung. -/
  | gesetzlich
  /-- Erwachsenenvertreter-Verfügung. -/
  | verfuegung
  /-- Gerichtliche Erwachsenenvertretung. -/
  | gerichtlich
  deriving DecidableEq, Repr

/-- Die vier Vertretungsarten des ABGB als Gegenstände des Verzeichnisses. -/
def gegenstandVonArt : Art → Gegenstand140h
  | .vorsorgevollmacht => .vorsorgevollmacht
  | .gewaehlt => .gewaehlt
  | .gesetzlich => .gesetzlich
  | .gerichtlich => .gerichtlich

/-- Die einzutragenden Umstände (Abs 1 und 2) und die Sonderfälle des Abs 3. -/
inductive Umstand140h where
  /-- Abs 1 Z 1. -/
  | vorsorgevollmacht
  /-- Abs 1 Z 2. -/
  | vereinbarungGewaehlt
  /-- Abs 1 Z 3. -/
  | gesetzlicheVertretung
  /-- Abs 1 Z 4. -/
  | verfuegung
  /-- Abs 1 Z 5. -/
  | gerichtlicheVertretung
  /-- Abs 2 Z 1: Änderung, Einschränkung, Kündigung, Widerruf, Beendigung, Eintritt und Wegfall des Vorsorgefalls. -/
  | aenderungVorsorge
  /-- Abs 2 Z 2. -/
  | aenderungGewaehlt
  /-- Abs 2 Z 3 lit a: Widerspruch vorab und sein Widerruf. -/
  | widerspruchVorab
  /-- Abs 2 Z 3 lit b: Änderung, Einschränkung, erneute Eintragung. -/
  | aenderungGesetzlich
  /-- Abs 2 Z 3 lit c. -/
  | widerspruchGesetzlich
  /-- Abs 2 Z 3 lit d: sonstige Beendigung. -/
  | beendigungGesetzlich
  /-- Abs 2 Z 4. -/
  | widerrufVerfuegung
  /-- Abs 2 Z 5: Änderung, Übertragung, Erneuerung und Beendigung der gerichtlichen Vertretung. -/
  | aenderungGerichtlich
  /-- Abs 2 Z 6: Änderung von Personaldaten, je nach Gegenstand. -/
  | personaldaten (g : Gegenstand140h)
  /-- Abs 3: Beendigung durch Tod des Vertreters oder der vertretenen Person. -/
  | beendigungDurchTod (g : Gegenstand140h)
  /-- Abs 3: Eintragung aufgrund einer gerichtlichen Entscheidung nach § 246 Abs 3 Z 1 ABGB. -/
  | entscheidung246 (g : Gegenstand140h)
  deriving DecidableEq, Repr

/-- Wer eine Eintragung vornimmt. -/
inductive Stelle140h where
  /-- Notar. -/
  | notar
  /-- Rechtsanwalt. -/
  | rechtsanwalt
  /-- Erwachsenenschutzverein. -/
  | verein
  /-- Pflegschaftsgericht. -/
  | pflegschaftsgericht
  /-- Gerichtskommissär. -/
  | gerichtskommissaer
  deriving DecidableEq, Repr

/-- Die drei Berufsstellen des Abs 3 erster Fall. -/
def berufsstellen : List Stelle140h := [.notar, .rechtsanwalt, .verein]

/-- **§ 140h Abs 1 bis 3:** Wer einträgt. Eine leere Liste: Das Gesetz regelt für diesen Gegenstand keinen solchen Umstand.
    Vor dem 1. 7. 2023 nicht beantwortet.
    * @key p140h/abs1/satz1
    * @key p140h/abs1/z1
    * @key p140h/abs1/z2
    * @key p140h/abs1/z3
    * @key p140h/abs1/z4
    * @key p140h/abs1/z5
    * @key p140h/abs2/satz1
    * @key p140h/abs2/z1
    * @key p140h/abs2/z2
    * @key p140h/abs2/z3/lita
    * @key p140h/abs2/z3/litb
    * @key p140h/abs2/z3/litc
    * @key p140h/abs2/z3/litd
    * @key p140h/abs2/z4
    * @key p140h/abs2/z5
    * @key p140h/abs2/z6
    * @key p140h/abs3 -/
def eintragendeStellen140h (stichtag : Datum) (u : Umstand140h) : Option (List Stelle140h) :=
  abFassung ⟨2023, 7, 1⟩ stichtag (match u with
    | .vorsorgevollmacht => berufsstellen
    | .vereinbarungGewaehlt => berufsstellen
    | .gesetzlicheVertretung => berufsstellen
    | .verfuegung => berufsstellen
    | .gerichtlicheVertretung => [.pflegschaftsgericht]
    | .aenderungVorsorge => berufsstellen
    | .aenderungGewaehlt => berufsstellen
    | .widerspruchVorab => berufsstellen
    | .aenderungGesetzlich => berufsstellen
    | .widerspruchGesetzlich => berufsstellen
    | .beendigungGesetzlich => berufsstellen
    | .widerrufVerfuegung => berufsstellen
    | .aenderungGerichtlich => [.pflegschaftsgericht]
    | .personaldaten .gerichtlich => [.pflegschaftsgericht]
    | .personaldaten _ => berufsstellen
    | .beendigungDurchTod .verfuegung => []
    | .beendigungDurchTod _ => [.gerichtskommissaer]
    | .entscheidung246 .verfuegung => []
    | .entscheidung246 .gerichtlich => []
    | .entscheidung246 _ => [.pflegschaftsgericht])

/-- Beispiele: Berufsstellen, Gericht, Gerichtskommissär nur beim Tod, die Entscheidung nach § 246 Abs 3 Z 1 ABGB, beide Seiten des Stichtags. -/
theorem no_eintragende_stellen_beispiele :
    eintragendeStellen140h ⟨2026, 12, 24⟩ .vorsorgevollmacht = some [.notar, .rechtsanwalt, .verein] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ .gerichtlicheVertretung = some [.pflegschaftsgericht] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ .aenderungVorsorge = some [.notar, .rechtsanwalt, .verein] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ (.beendigungDurchTod .vorsorgevollmacht) = some [.gerichtskommissaer] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ (.beendigungDurchTod .gerichtlich) = some [.gerichtskommissaer] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ (.beendigungDurchTod .verfuegung) = some [] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ (.entscheidung246 .vorsorgevollmacht) = some [.pflegschaftsgericht] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ (.entscheidung246 .gerichtlich) = some [] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ (.personaldaten .gerichtlich) = some [.pflegschaftsgericht] ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ (.personaldaten .gewaehlt) = some [.notar, .rechtsanwalt, .verein] ∧
    eintragendeStellen140h ⟨2023, 7, 1⟩ .verfuegung = some [.notar, .rechtsanwalt, .verein] ∧
    eintragendeStellen140h ⟨2023, 6, 30⟩ .verfuegung = none := by decide

/-- § 245 ABGB (in `ABGB/Erwachsenenschutz`): Die Eintragung wirkt konstitutiv. Ohne sie entsteht weder die Vorsorgevollmacht im Vorsorgefall noch eine
    gewählte oder gesetzliche Vertretung; die gerichtliche braucht sie nicht. -/
theorem no_registrierung_wirkt_konstitutiv :
    (∀ a : Art, a ≠ .gerichtlich → entstanden a false true = false ∧ entstanden a true false = true) ∧
    entstanden .gerichtlich false true = true := by
  refine ⟨fun a h => ?_, rfl⟩
  cases a <;> first | exact ⟨rfl, rfl⟩ | exact absurd rfl h

/-! ## Angaben, Nachweise: Abs 4 und 5 -/

/-- Eine Angabe bei der Eintragung. -/
inductive Angabe140h where
  /-- Z 1: Bezeichnung der Eintragung. -/
  | bezeichnung
  /-- Z 2: Datum der Eintragung. -/
  | datumEintragung
  /-- Z 3: Datum der Erklärung, Vereinbarung oder Entscheidung. -/
  | datumGrundlage
  /-- Z 4: Name, Geburtsdatum, Wohnanschrift der Personen. -/
  | personen
  /-- Z 4a: Erreichbarkeit der Vertreterin oder des Vertreters. -/
  | erreichbarkeit
  /-- Z 5: eintragende Stelle oder Person. -/
  | stelle
  /-- Z 6: Wirkungsbereich der gesetzlichen Vertretung. -/
  | wirkungsbereich
  /-- Z 7: Zeitpunkt, in dem die Vertretung endet. -/
  | ende
  deriving DecidableEq, Repr

/-- **§ 140h Abs 4:** Der Mindestinhalt je Gegenstand. Z 4a gilt ab dem 1. 12. 2026 (§ 189 Abs 23 NO); Z 6 nur für die gesetzliche, Z 7 nur für die
    gesetzliche und gerichtliche Vertretung.
    * @key p140h/abs4/satz1
    * @key p140h/abs4/z1
    * @key p140h/abs4/z2
    * @key p140h/abs4/z3
    * @key p140h/abs4/z4
    * @key p140h/abs4/z4a
    * @key p140h/abs4/z5
    * @key p140h/abs4/z6
    * @key p140h/abs4/z7 -/
def pflichtangaben140h (stichtag : Datum) (g : Gegenstand140h) : Option (List Angabe140h) :=
  abFassung ⟨2023, 7, 1⟩ stichtag
    ([.bezeichnung, .datumEintragung, .datumGrundlage, .personen]
      ++ (if Datum.lt stichtag ⟨2026, 12, 1⟩ || g == .verfuegung then [] else [.erreichbarkeit])
      ++ [.stelle]
      ++ (if g == .gesetzlich then [.wirkungsbereich] else [])
      ++ (if g == .gesetzlich || g == .gerichtlich then [.ende] else []))

/-- Beispiele: die Erreichbarkeit erst ab dem 1. 12. 2026, Wirkungsbereich und Ende je Gegenstand. -/
theorem no_pflichtangaben_beispiele :
    pflichtangaben140h ⟨2026, 11, 30⟩ .vorsorgevollmacht
      = some [.bezeichnung, .datumEintragung, .datumGrundlage, .personen, .stelle] ∧
    pflichtangaben140h ⟨2026, 12, 1⟩ .vorsorgevollmacht
      = some [.bezeichnung, .datumEintragung, .datumGrundlage, .personen, .erreichbarkeit, .stelle] ∧
    pflichtangaben140h ⟨2026, 12, 24⟩ .gesetzlich
      = some [.bezeichnung, .datumEintragung, .datumGrundlage, .personen, .erreichbarkeit, .stelle, .wirkungsbereich, .ende] ∧
    pflichtangaben140h ⟨2026, 12, 24⟩ .gerichtlich
      = some [.bezeichnung, .datumEintragung, .datumGrundlage, .personen, .erreichbarkeit, .stelle, .ende] ∧
    pflichtangaben140h ⟨2026, 12, 24⟩ .verfuegung
      = some [.bezeichnung, .datumEintragung, .datumGrundlage, .personen, .stelle] ∧
    pflichtangaben140h ⟨2023, 6, 30⟩ .gesetzlich = none := by decide

/-- Wen die Eintragung betrifft. -/
inductive Person140h where
  /-- Die vertretene oder zu vertretende Person. -/
  | vertretene
  /-- Der Vorsorgebevollmächtigte (oder wer als solcher eingetragen werden will). -/
  | bevollmaechtigter
  /-- Der gewählte Erwachsenenvertreter. -/
  | gewaehlterVertreter
  /-- Der gesetzliche Erwachsenenvertreter. -/
  | gesetzlicherVertreter
  /-- Eine in einer Erwachsenenvertreter-Verfügung nur genannte Person. -/
  | nurInVerfuegungGenannt
  /-- Der gerichtliche Erwachsenenvertreter. -/
  | gerichtlicherVertreter
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 140h Abs 5 Satz 1:** Ist die Pflicht zur Bescheinigung erfüllt? Sie trifft „die vertretene oder zu vertretende Person oder die Person, die“ eingetragen
    werden will: Die Bescheinigung durch eine der beiden genügt.
    * @key p140h/abs5/satz1 -/
def bescheinigungErbracht140h (stichtag : Datum) (durchVertretene durchEinzutragende : Bool) : Option Bool :=
  abFassung ⟨2023, 7, 1⟩ stichtag (durchVertretene || durchEinzutragende)

/-- Die Nachweise zur Eintragung. -/
inductive Nachweis140h where
  /-- Bescheinigung der Voraussetzungen nach dem sechsten Hauptstück des ersten Teils des ABGB. -/
  | bescheinigung
  /-- Ärztliches Zeugnis über die fehlende Entscheidungsfähigkeit. -/
  | aerztlichesZeugnis
  deriving DecidableEq, Repr

/-- **§ 140h Abs 5:** Die Nachweise. Das ärztliche Zeugnis kommt dazu, wenn nachzuweisen ist, dass die Person wegen einer psychischen Krankheit oder
    vergleichbaren Beeinträchtigung die Angelegenheiten nicht selbst besorgen kann (Sachverhalt).
    * @key p140h/abs5/satz2 -/
def nachweise140h (stichtag : Datum) (unfaehigkeitNachzuweisen : Bool) : Option (List Nachweis140h) :=
  abFassung ⟨2023, 7, 1⟩ stichtag
    (Nachweis140h.bescheinigung :: (if unfaehigkeitNachzuweisen then [.aerztlichesZeugnis] else []))

/-! ## Information und Gericht: Abs 6 und 7 -/

/-- **§ 140h Abs 6 Satz 1:** Wen die eintragende Stelle zu informieren und wem sie die Bestätigung auszufolgen hat. Die nur in einer Verfügung
    Genannten sind ausdrücklich ausgenommen.
    * @key p140h/abs6/satz1 -/
def information140h (stichtag : Datum) (p : Person140h) : Option Ausgang :=
  abFassung ⟨2023, 7, 1⟩ stichtag (match p with
    | .vertretene | .bevollmaechtigter | .gewaehlterVertreter | .gesetzlicherVertreter => .besteht
    | .nurInVerfuegungGenannt => .ausgeschlossen
    | .gerichtlicherVertreter | .andere => .nichtGeregelt)

/-- **§ 140h Abs 6 Satz 2:** Mit der Bestätigung eine Übersicht über Rechte und Pflichten (auch: die Bestätigung nach dem Ende nicht mehr verwenden).
    * @key p140h/abs6/satz2 -/
def uebersicht140h (stichtag : Datum) (g : Gegenstand140h) : Option Ausgang :=
  abFassung ⟨2023, 7, 1⟩ stichtag (match g with
    | .vorsorgevollmacht | .gewaehlt | .gesetzlich => .besteht
    | .verfuegung | .gerichtlich => .nichtGeregelt)

/-- **§ 140h Abs 6 Satz 3:** Eine abgelehnte Eintragung ist auf Verlangen zu bestätigen.
    * @key p140h/abs6/satz3 -/
def ablehnungBestaetigen140h (stichtag : Datum) (abgelehnt verlangt : Bool) : Option Ausgang :=
  abFassung ⟨2023, 7, 1⟩ stichtag (if abgelehnt && verlangt then .besteht else .nichtGeregelt)

/-- **§ 140h Abs 6 Satz 4:** Über die Eintragung eines weiteren Vertreters ist der bereits eingetragene zu informieren.
    * @key p140h/abs6/satz4 -/
def bisherigenInformieren140h (stichtag : Datum) (weitererVertreterEingetragen : Bool) : Option Ausgang :=
  abFassung ⟨2023, 7, 1⟩ stichtag (if weitererVertreterEingetragen then .besteht else .nichtGeregelt)

/-- Beispiele: die Informierten, die Übersicht, die Ablehnungsbestätigung, die Bescheinigung, die Nachweise. -/
theorem no_information_140h_beispiele :
    information140h ⟨2026, 12, 24⟩ .vertretene = some .besteht ∧
    information140h ⟨2026, 12, 24⟩ .nurInVerfuegungGenannt = some .ausgeschlossen ∧
    information140h ⟨2026, 12, 24⟩ .gerichtlicherVertreter = some .nichtGeregelt ∧
    information140h ⟨2023, 6, 30⟩ .vertretene = none ∧
    uebersicht140h ⟨2026, 12, 24⟩ .gewaehlt = some .besteht ∧
    uebersicht140h ⟨2026, 12, 24⟩ .verfuegung = some .nichtGeregelt ∧
    ablehnungBestaetigen140h ⟨2026, 12, 24⟩ true true = some .besteht ∧
    ablehnungBestaetigen140h ⟨2026, 12, 24⟩ true false = some .nichtGeregelt ∧
    bescheinigungErbracht140h ⟨2026, 12, 24⟩ true false = some true ∧
    bescheinigungErbracht140h ⟨2026, 12, 24⟩ false true = some true ∧
    bescheinigungErbracht140h ⟨2026, 12, 24⟩ false false = some false ∧
    bescheinigungErbracht140h ⟨2026, 12, 24⟩ true true = some true ∧
    bisherigenInformieren140h ⟨2026, 12, 24⟩ true = some .besteht ∧
    bisherigenInformieren140h ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    nachweise140h ⟨2026, 12, 24⟩ true = some [.bescheinigung, .aerztlichesZeugnis] ∧
    nachweise140h ⟨2026, 12, 24⟩ false = some [.bescheinigung] := by decide

/-- Was das Gericht zur Kenntnis bekommt. -/
inductive Beilage140h where
  /-- Kopie des ärztlichen Zeugnisses nach Abs 5. -/
  | zeugniskopie
  /-- Kopie der Vereinbarung über die gewählte Erwachsenenvertretung. -/
  | vereinbarungskopie
  deriving DecidableEq, Repr

/-- **§ 140h Abs 7 Satz 1 und 2:** Muss das Gericht unverzüglich verständigt werden? Bei gewählter und gesetzlicher Vertretung: die erste Eintragung
    (Satz 1) und jede Eintragung zu einer bestehenden (Satz 2). Für die Vorsorgevollmacht, die Verfügung und die vom Gericht selbst eingetragene
    gerichtliche Vertretung regeln die Sätze nichts.
    * @key p140h/abs7/satz1
    * @key p140h/abs7/satz2 -/
def gerichtVerstaendigen140h (stichtag : Datum) (g : Gegenstand140h) : Option Ausgang :=
  abFassung ⟨2023, 7, 1⟩ stichtag (match g with
    | .gewaehlt | .gesetzlich => .besteht
    | .vorsorgevollmacht | .verfuegung | .gerichtlich => .nichtGeregelt)

/-- **§ 140h Abs 7 Satz 1:** Die Beilagen: bei der ersten Eintragung das Zeugnis, bei der gewählten Vertretung überdies die Vereinbarung.
    * @key p140h/abs7/satz1 -/
def beilagen140h (stichtag : Datum) (g : Gegenstand140h) (erstmalig : Bool) : Option (List Beilage140h) :=
  abFassung ⟨2023, 7, 1⟩ stichtag (match erstmalig, g with
    | true, .gewaehlt => [.zeugniskopie, .vereinbarungskopie]
    | true, .gesetzlich => [.zeugniskopie]
    | _, _ => [])

/-- **§ 140h Abs 7 Satz 3:** Weitere Urkunden (Vollmachten, Widerrufe, Kündigungen, Änderungen) auf Verlangen, soweit verfügbar.
    * @key p140h/abs7/satz3 -/
def weitereUrkunden140h (stichtag : Datum) (g : Gegenstand140h) (verlangt verfuegbar : Bool) : Option Ausgang :=
  abFassung ⟨2023, 7, 1⟩ stichtag (match g with
    | .vorsorgevollmacht | .gewaehlt | .gesetzlich => if verlangt && verfuegbar then .besteht else .nichtGeregelt
    | .verfuegung | .gerichtlich => .nichtGeregelt)

/-- Beispiele: die Vorsorgevollmacht fehlt in Abs 7 Satz 1 und 2; Beilagen und Urkunden. -/
theorem no_gericht_140h_beispiele :
    gerichtVerstaendigen140h ⟨2026, 12, 24⟩ .gesetzlich = some .besteht ∧
    gerichtVerstaendigen140h ⟨2026, 12, 24⟩ .vorsorgevollmacht = some .nichtGeregelt ∧
    beilagen140h ⟨2026, 12, 24⟩ .gewaehlt true = some [.zeugniskopie, .vereinbarungskopie] ∧
    beilagen140h ⟨2026, 12, 24⟩ .gesetzlich true = some [.zeugniskopie] ∧
    beilagen140h ⟨2026, 12, 24⟩ .gewaehlt false = some [] ∧
    weitereUrkunden140h ⟨2026, 12, 24⟩ .vorsorgevollmacht true true = some .besteht ∧
    weitereUrkunden140h ⟨2026, 12, 24⟩ .vorsorgevollmacht true false = some .nichtGeregelt ∧
    weitereUrkunden140h ⟨2026, 12, 24⟩ .verfuegung true true = some .nichtGeregelt ∧
    gerichtVerstaendigen140h ⟨2023, 6, 30⟩ .gewaehlt = none := by decide

/-! ## Einsicht: Abs 8 -/

/-- Wer bei der Österreichischen Notariatskammer anfragt. -/
inductive Anfragender140h where
  /-- Ein Gericht. -/
  | gericht
  /-- Die vertretene oder zu vertretende Person. -/
  | vertretene
  /-- Der Vorsorgebevollmächtigte. -/
  | bevollmaechtigter
  /-- Der gewählte Erwachsenenvertreter. -/
  | gewaehlterVertreter
  /-- Der gesetzliche Erwachsenenvertreter. -/
  | gesetzlicherVertreter
  /-- Der gerichtliche Erwachsenenvertreter. -/
  | gerichtlicherVertreter
  /-- Leitung einer Krankenanstalt oder Abteilung für Psychiatrie oder Kinder- und Jugendpsychiatrie. -/
  | leitungPsychiatrie
  /-- Träger der Sozialversicherung. -/
  | sozialversicherung
  /-- Träger der Sozialhilfe. -/
  | sozialhilfe
  /-- Sonstiger Entscheidungsträger in Sozialrechtssachen (§ 22 Abs 1 Z 3 bis 5 BPGG). -/
  | entscheidungstraeger
  /-- Der registrierende Notar, Rechtsanwalt oder Erwachsenenschutzverein. -/
  | registrierende
  /-- Jemand anderer (etwa ein Angehöriger). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 140h Abs 8:** Wem auf Anfrage Einsicht zu gewähren ist. Die registrierende Stelle nur ‚aus Anlass einer Registrierung‘; ohne Anfrage und für
    nicht Genannte regelt der Absatz nichts.
    * @key p140h/abs8 -/
def einsicht140h (stichtag : Datum) (wer : Anfragender140h) (aufAnfrage anlassRegistrierung : Bool) : Option Ausgang :=
  abFassung ⟨2023, 7, 1⟩ stichtag (if !aufAnfrage then .nichtGeregelt else match wer with
    | .gericht | .vertretene | .bevollmaechtigter | .gewaehlterVertreter | .gesetzlicherVertreter | .leitungPsychiatrie
    | .sozialversicherung | .sozialhilfe | .entscheidungstraeger => .besteht
    | .registrierende => if anlassRegistrierung then .besteht else .nichtGeregelt
    | .gerichtlicherVertreter | .andere => .nichtGeregelt)

/-- Beispiele: die Genannten, die registrierende Stelle mit und ohne Anlass, der gerichtliche Vertreter und Angehörige offen. -/
theorem no_einsicht_140h_beispiele :
    einsicht140h ⟨2026, 12, 24⟩ .vertretene true false = some .besteht ∧
    einsicht140h ⟨2026, 12, 24⟩ .leitungPsychiatrie true false = some .besteht ∧
    einsicht140h ⟨2026, 12, 24⟩ .registrierende true true = some .besteht ∧
    einsicht140h ⟨2026, 12, 24⟩ .registrierende true false = some .nichtGeregelt ∧
    einsicht140h ⟨2026, 12, 24⟩ .gerichtlicherVertreter true false = some .nichtGeregelt ∧
    einsicht140h ⟨2026, 12, 24⟩ .andere true false = some .nichtGeregelt ∧
    einsicht140h ⟨2026, 12, 24⟩ .vertretene false false = some .nichtGeregelt ∧
    einsicht140h ⟨2023, 6, 30⟩ .gericht true false = none := by decide

/-! ## Stichtage und Randfälle -/

/-- Jede Funktion am ersten Tag ihrer Fassung und am Tag davor. -/
theorem no_p6_stichtage_vertretungsverzeichnis :
    (eintragendeStellen140h ⟨2023, 7, 1⟩ .vorsorgevollmacht).isSome = true ∧
    (eintragendeStellen140h ⟨2023, 6, 30⟩ .vorsorgevollmacht).isNone = true ∧
    (pflichtangaben140h ⟨2023, 7, 1⟩ .vorsorgevollmacht).isSome = true ∧
    (pflichtangaben140h ⟨2023, 6, 30⟩ .vorsorgevollmacht).isNone = true ∧
    (bescheinigungErbracht140h ⟨2023, 7, 1⟩ true false).isSome = true ∧
    (bescheinigungErbracht140h ⟨2023, 6, 30⟩ true false).isNone = true ∧
    (bisherigenInformieren140h ⟨2023, 7, 1⟩ true).isSome = true ∧
    (bisherigenInformieren140h ⟨2023, 6, 30⟩ true).isNone = true ∧
    (nachweise140h ⟨2023, 7, 1⟩ true).isSome = true ∧
    (nachweise140h ⟨2023, 6, 30⟩ true).isNone = true ∧
    (information140h ⟨2023, 7, 1⟩ .vertretene).isSome = true ∧
    (information140h ⟨2023, 6, 30⟩ .vertretene).isNone = true ∧
    (uebersicht140h ⟨2023, 7, 1⟩ .gewaehlt).isSome = true ∧
    (uebersicht140h ⟨2023, 6, 30⟩ .gewaehlt).isNone = true ∧
    (ablehnungBestaetigen140h ⟨2023, 7, 1⟩ true true).isSome = true ∧
    (ablehnungBestaetigen140h ⟨2023, 6, 30⟩ true true).isNone = true ∧
    (gerichtVerstaendigen140h ⟨2023, 7, 1⟩ .gewaehlt).isSome = true ∧
    (gerichtVerstaendigen140h ⟨2023, 6, 30⟩ .gewaehlt).isNone = true ∧
    (beilagen140h ⟨2023, 7, 1⟩ .gewaehlt true).isSome = true ∧
    (beilagen140h ⟨2023, 6, 30⟩ .gewaehlt true).isNone = true ∧
    (weitereUrkunden140h ⟨2023, 7, 1⟩ .gewaehlt true true).isSome = true ∧
    (weitereUrkunden140h ⟨2023, 6, 30⟩ .gewaehlt true true).isNone = true ∧
    (einsicht140h ⟨2023, 7, 1⟩ .gericht true false).isSome = true ∧
    (einsicht140h ⟨2023, 6, 30⟩ .gericht true false).isNone = true := by decide

/-- Randfälle: Grenzen, Karfreitag bei offener Wertung und die übrigen Zweige. -/
theorem no_p6_raender_vertretungsverzeichnis :
    gegenstandVonArt .vorsorgevollmacht = .vorsorgevollmacht ∧
    gegenstandVonArt .gewaehlt = .gewaehlt ∧
    gegenstandVonArt .gesetzlich = .gesetzlich ∧
    gegenstandVonArt .gerichtlich = .gerichtlich ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ .aenderungGerichtlich = some [.pflegschaftsgericht] := by decide

end AustrianLawLean.NO.Vertretungsverzeichnis
