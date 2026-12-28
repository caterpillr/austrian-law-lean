import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WrWettG.Spielerschutz

/-!
# Wiener Wettengesetz: Sorgfaltspflichten gegenüber Wettkundinnen und Wettkunden (§§ 21d bis 21g)

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000511): § 21d (`LWI40014288`), § 21e
(`LWI40013611`), § 21f (`LWI40014289`), § 21g (`LWI40013613`). Zum Geltungsbeginn verglichen: § 21d (`LWI40013610`) und § 21f
(`LWI40013612`) am 1. September 2019. Verwiesene Bestimmungen des FM-GwG (Gesetzesnummer 20009769, § 28 Z 6 Wiener Wettengesetz:
Fassung BGBl. I Nr. 62/2019): § 7 (`NOR40216650`), § 8 (`NOR40189669`), § 20 (`NOR40216658`).

Kernzitate (wörtlich):

* **§ 21d Abs 1 lit a, d, e:** „bei Begründung einer Geschäftsbeziehung“, „im Falle des § 5 Z 4 FM-GwG (Verdacht der Geldwäsche oder
  Terrorismusfinanzierung)“ und „bei Zweifeln an der Echtheit oder der Angemessenheit zuvor erhaltener Kundinnen- bzw.
  Kundenidentifikationsdaten“.
* **§ 21e Abs 1:** „Unter den Voraussetzungen des § 8 Abs. 1 und Abs. 2 FM-GwG kann die Wettunternehmerin oder der Wettunternehmer
  vereinfachte Sorgepflichten anwenden.“
* **§ 21f Abs 1 lit b:** „bei natürlichen oder juristischen Personen, die in Drittländern mit hohem Risiko niedergelassen sind“.
* **§ 21f Abs 10 Satz 1:** „so hat die Wettunternehmerin oder der Wettunternehmer für mindestens zwölf Monate das von dieser Person
  weiterhin ausgehende Risiko zu berücksichtigen und so lange angemessen und risikoorientierte Maßnahmen zu treffen, bis davon
  auszugehen ist, dass diese Person kein Risiko mehr darstellt“.
* **§ 21g Abs 2:** „Wird der Aufforderung nicht nachgekommen oder ist der Nachweis ungenügend, dürfen mit dieser Wettkundin oder
  diesem Wettkunden keine weiteren Wetten abgeschlossen, keine weiteren Wetten dieser Person vermittelt werden, darf diese Wettkundin
  oder dieser Wettkunde nicht vermittelt werden und dürfen keine Gewinne ausgezahlt werden.“

Aus dem FM-GwG: **§ 7 Abs 6 Satz 1** (§ 21d Abs 7): die Sorgfaltspflichten sind „zu geeigneter Zeit auch auf die bestehende
Kundschaft auf risikobasierter Grundlage anzuwenden“. **§ 20 Abs 1 Satz 2** (§ 21b Abs 7): Liegt ein meldepflichtiger Sachverhalt nahe
und würde die Anwendung die Verfolgung der Begünstigten behindern können, sind sie „auszusetzen“, stattdessen ist zu melden.
**§ 8 Abs 2 Satz 2** (§ 21e): „Insbesondere dürfen sie nicht von einem geringen
Risiko der Geldwäscherei oder der Terrorismusfinanzierung ausgehen, wenn die ihnen vorliegenden Informationen darauf schließen
lassen, dass das Risiko der Geldwäscherei oder der Terrorismusfinanzierung möglicherweise nicht gering ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 21a bis 21g stehen seit dem 7. August 2019 im Gesetz (am 7. Jänner 2019 führt das RIS keinen dieser Paragraphen). Die
Fassung vom 1. September 2020 (LGBl. Nr. 52/2020) ergänzte in § 21d den Abs 8 und Verweise, in § 21f Verweise; die hier gerechneten
Fälle und Schwellen blieben gleich. Vor dem 7. August 2019 geben alle Funktionen mit Stichtag `none`.

Ab 10. Juli 2027 gilt die Verordnung (EU) 2024/1624 unmittelbar auch für Anbieter von Wetten (Art 2 Nr 12, Art 3 Z 3; Ausnahmen nach
Art 4 sind für Sportwetten-Anbieter nur eingeschränkt möglich); Schwellen und Pflichten sind dann neu zu prüfen (hier nicht geprüft).

## Rechtsprechung

Abgefragt (VwGH): `ris.py judikatur "WettenG Wr §21"` und je `§21d`, `§21f`, `§21g` (0 Treffer). Keine Rechtsprechung gefunden.

## Befunde

* **Die Schwellen sind nur ein Fall von mehreren** (§ 21d Abs 1 und 7): Bei Verdacht, bei Zweifeln an früheren Identitätsdaten, bei
  Begründung einer Geschäftsbeziehung, bei geänderten Umständen und bei Kontaktpflichten (§ 21d Abs 7) gelten die Sorgfaltspflichten auch bei einem Einsatz von einem Cent (`verdacht_reicht_wette`).
* **Bei Verdacht kann Prüfen verboten sein** (§ 21b Abs 7 mit § 20 Abs 1 FM-GwG): Könnte die Prüfung die Verfolgung behindern, ist
  sie auszusetzen und stattdessen zu melden (`warnung_setzt_aus`).
* **Vereinfachung ist eine Befugnis, keine Pflicht**, und sie lässt die Überwachung stehen (§ 21e Abs 1 und 2, Wortlaut; nicht gerechnet). Sobald die
  vorliegenden Informationen auf ein nicht geringes Risiko schließen lassen, ist sie nach § 8 Abs 2 FM-GwG ausgeschlossen.
* **Nach dem Ausscheiden aus dem Amt** sind mindestens zwölf Monate lang angemessene, risikoorientierte Maßnahmen zu treffen; danach
  entscheidet eine Wertung, kein Datum (`pep_nach_zwoelf_monaten_offen`).
* **Die Sperre des § 21g Abs 2 trifft auch die Auszahlung:** Wer den geforderten Nachweis schuldig bleibt, darf nicht nur nicht
  mehr wetten, es darf der Person auch kein Gewinn ausgezahlt werden (Wortlaut; in `treuhand`).

## Nicht modelliert

* § 21f Abs 7 bis 9 (besondere Schritte bei politisch exponierten Personen, nachträgliches Bekanntwerden, Familie und
  Nahestehende).
* § 21d Abs 7 Satz 1 mit § 7 Abs 7 FM-GwG, ein Verbot: Können die Sorgfaltspflichten (außer § 6 Abs 1 Z 6 und 7 FM-GwG) nicht
  erfüllt werden, dürfen keine Transaktionen ausgeführt und keine Geschäftsbeziehung begründet werden, eine bestehende ist zu
  beenden, und eine Verdachtsmeldung ist zu erwägen.
* § 21d Abs 2 bis 6, Abs 7 im Übrigen und Abs 8 (Inhalt der Sorgfaltspflichten, Überprüfung nach FM-GwG, Zeitpunkt, Ausführung durch Dritte): Verweise auf das
  FM-GwG.
* § 21f Abs 2 und 3 (besondere Aufmerksamkeit, Risikofaktoren der Richtlinie), Abs 6 (Beschränkung der Geschäfte ohne Maß), Abs 11.
* § 21g Abs 1 (Identität und Befugnis vertretungsberechtigter Personen; Meldung von Änderungen).
* Wer in einem ‚Drittland mit hohem Risiko‘ ist (§ 2 Z 19 mit Verweis auf § 16 FM-GwG): Tatsache (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21d bis 21g Wiener Wettengesetz, §§ 7, 8 und 20 FM-GwG | `warnung_setzt_aus`, `anzeichen_schliessen_aus`, `pep_nach_zwoelf_monaten_offen`

namespace AustrianLawLean.WrWettG.Sorgfalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Seit diesem Tag stehen die §§ 21a bis 21g im Gesetz. -/
def geltungAb : Datum := ⟨2019, 8, 7⟩

/-! ## § 21d Abs 1: Wann gelten Sorgfaltspflichten? -/

/-- Die Tatsachen zu einem Wettvorgang nach § 21d Abs 1. Beträge in Cent; `einsaetze` und `gewinne` sind alle, die möglicherweise
    zeitnah liegen (`zeitnah` ist die Wertung dazu, siehe `Spielerschutz.sorgfaltspflicht`). `gelegentlich` ist die Transaktion
    nach § 5 Z 2 FM-GwG (Eingabe, nicht gelesen). -/
structure Vorgang where
  /-- lit a: Begründung einer Geschäftsbeziehung. -/
  begruendung : Bool
  /-- lit b: Einsätze. -/
  einsaetze : List Nat
  /-- lit b: Gewinne. -/
  gewinne : List Nat
  zeitnah : Wertung
  /-- lit c. -/
  gelegentlich : Wertung
  /-- lit d: Verdacht auf Geldwäsche oder Terrorismusfinanzierung. -/
  verdacht : Bool
  /-- lit e: Zweifel an früheren Identifikationsdaten. -/
  zweifel : Bool
  /-- § 21d Abs 7: bei der Kundschaft ändern sich maßgebliche Umstände. -/
  umstaendeGeaendert : Bool
  /-- § 21d Abs 7: Die Wettunternehmerin ist rechtlich verpflichtet, die Kundschaft im Kalenderjahr zur Überprüfung von Angaben zum
      wirtschaftlichen Eigentümer zu kontaktieren, oder nach der Richtlinie 2011/16/EU dazu verpflichtet. -/
  kontaktpflicht : Bool
  /-- § 21d Abs 7 mit § 7 Abs 6 Satz 1 FM-GwG: Ist bei bestehender Kundschaft auf risikobasierter Grundlage jetzt eine Prüfung
      fällig, auch ohne besonderen Anlass? -/
  risikobasiertFaellig : Wertung
  /-- § 21b Abs 7 mit § 20 Abs 1 Satz 2 FM-GwG: Kann vernünftigerweise angenommen werden, dass die Prüfung die Verfolgung der
      Begünstigten behindern könnte? Nur bei Verdacht gelesen. -/
  pruefungWuerdeWarnen : Wertung

/-- § 21b Abs 7 mit § 20 Abs 1 Satz 2 FM-GwG: Sind die Sorgfaltspflichten auszusetzen und ist stattdessen umgehend zu melden?
    `none` vor dem 7. August 2019. -/
def aussetzenUndMelden (stichtag : Datum) (v : Vorgang) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (Wertung.und (Wertung.ofBool v.verdacht) v.pruefungWuerdeWarnen)

/-- § 21d Abs 1 und Abs 7 Satz 2: Sorgfaltspflichten sind „in folgenden Fällen“ und auch bei geänderten Umständen oder einer
    Kontaktpflicht anzuwenden, bei bestehender Kundschaft auch auf risikobasierter Grundlage; ein Fall genügt. `nein` heißt ‚jetzt nicht
    anzuwenden‘: kein Fall, oder auszusetzen (`aussetzenUndMelden`). `none` vor dem 7. August 2019. -/
def pflicht (stichtag : Datum) (v : Vorgang) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (Wertung.und (Wertung.nicht (Wertung.und (Wertung.ofBool v.verdacht) v.pruefungWuerdeWarnen))
    (Wertung.oder (Wertung.ofBool (v.begruendung || v.verdacht || v.zweifel || v.umstaendeGeaendert || v.kontaktpflicht))
      (Wertung.oder v.risikobasiertFaellig
        (Wertung.oder v.gelegentlich
          (Wertung.oder (Spielerschutz.sorgfaltspflicht Spielerschutz.schwelleEinsatzCent v.einsaetze v.zeitnah)
            (Spielerschutz.sorgfaltspflicht Spielerschutz.schwelleGewinnCent v.gewinne v.zeitnah))))))

/-- Ein gewöhnlicher kleiner Vorgang ohne Anlass. Angenommen ist, dass weder eine risikobasierte Prüfung fällig ist noch eine
    Prüfung jemanden warnen könnte. -/
def musterVorgang : Vorgang :=
  { begruendung := false, einsaetze := [1000], gewinne := [], zeitnah := .nein, gelegentlich := .nein, verdacht := false,
    zweifel := false, umstaendeGeaendert := false, kontaktpflicht := false, risikobasiertFaellig := .nein,
    pruefungWuerdeWarnen := .nein }

/-- Befund: Bei Verdacht gelten die Sorgfaltspflichten unabhängig von den Beträgen (lit d), für jeden Vorgang ab dem
    7. August 2019, solange die Prüfung nicht warnen könnte. -/
theorem verdacht_reicht_wette (s : Datum) (v : Vorgang) (hs : Datum.lt s geltungAb = false) (h : v.verdacht = true)
    (hw : v.pruefungWuerdeWarnen = .nein) : pflicht s v = some .ja := by
  unfold pflicht
  simp only [hs, h, hw, Bool.or_true, Bool.true_or, Wertung.ofBool, Bool.false_eq_true, ↓reduceIte, Option.some.injEq]
  cases v.risikobasiertFaellig <;> cases Wertung.oder v.gelegentlich
    (Wertung.oder (Spielerschutz.sorgfaltspflicht Spielerschutz.schwelleEinsatzCent v.einsaetze v.zeitnah)
      (Spielerschutz.sorgfaltspflicht Spielerschutz.schwelleGewinnCent v.gewinne v.zeitnah)) <;> rfl

/-- Befund: Bei Verdacht und Warngefahr wird nicht geprüft, sondern gemeldet. -/
theorem warnung_setzt_aus (s : Datum) (v : Vorgang) (hs : Datum.lt s geltungAb = false) (h : v.verdacht = true)
    (hw : v.pruefungWuerdeWarnen = .ja) : pflicht s v = some .nein ∧ aussetzenUndMelden s v = some .ja := by
  simp [pflicht, aussetzenUndMelden, hs, h, hw, Wertung.und, Wertung.nicht, Wertung.ofBool]

example : pflicht ⟨2026, 3, 1⟩ { musterVorgang with verdacht := true, pruefungWuerdeWarnen := .ja } = some .nein :=
  (warnung_setzt_aus _ _ (by decide) rfl rfl).1

example : pflicht ⟨2026, 3, 1⟩ { musterVorgang with verdacht := true, pruefungWuerdeWarnen := .offen } = some .offen ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with risikobasiertFaellig := .ja } = some .ja ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with risikobasiertFaellig := .offen } = some .offen ∧
    aussetzenUndMelden ⟨2026, 3, 1⟩ { musterVorgang with pruefungWuerdeWarnen := .ja } = some .nein ∧
    aussetzenUndMelden ⟨2019, 8, 6⟩ musterVorgang = none := by decide

example : pflicht ⟨2026, 3, 1⟩ { musterVorgang with verdacht := true } = some .ja :=
  verdacht_reicht_wette _ _ (by decide) rfl rfl

/-- Beispiele (Grenzen): 1 000 Euro Einsatz nein, 1 000,01 Euro ja; 2 000 Euro Gewinn nein, 2 000,01 Euro ja; zwei Einsätze zu je
    600 Euro hängen an „zeitnah“; vor dem 7. August 2019 keine Antwort. -/
example :
    pflicht ⟨2019, 8, 7⟩ { musterVorgang with einsaetze := [100000] } = some .nein ∧
    pflicht ⟨2019, 8, 7⟩ { musterVorgang with einsaetze := [100001] } = some .ja ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with gewinne := [200000] } = some .nein ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with gewinne := [200001] } = some .ja ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with einsaetze := [60000, 60000], zeitnah := .offen } = some .offen ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with begruendung := true } = some .ja ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with umstaendeGeaendert := true } = some .ja ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with kontaktpflicht := true } = some .ja ∧
    pflicht ⟨2019, 8, 6⟩ { musterVorgang with verdacht := true } = none := by decide

/-! ## § 21e: Vereinfachte Sorgfaltspflichten -/

/-- § 21e Abs 1 mit § 8 Abs 1 und 2 FM-GwG: Darf vereinfacht geprüft werden? `geringesRisikoAnalyse`: die Risikoanalyse stellt in
    dem Bereich geringes Risiko fest; `vergewissert`: die konkrete Beziehung oder Transaktion hat tatsächlich geringes Risiko;
    `anzeichenErhoehtesRisiko`: die Informationen lassen auf ein möglicherweise nicht geringes Risiko schließen. -/
def vereinfachtZulaessig (stichtag : Datum) (geringesRisikoAnalyse vergewissert anzeichenErhoehtesRisiko : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (Wertung.und geringesRisikoAnalyse (Wertung.und vergewissert (Wertung.nicht anzeichenErhoehtesRisiko)))

/-- Befund: Steht fest, dass die Informationen auf ein nicht geringes Risiko schließen lassen, ist die Vereinfachung
    ausgeschlossen, auch wenn die Risikoanalyse den Bereich als gering einstuft. -/
theorem anzeichen_schliessen_aus (s : Datum) (hs : Datum.lt s geltungAb = false) (a b : Wertung) :
    vereinfachtZulaessig s a b .ja = some .nein := by
  unfold vereinfachtZulaessig
  cases a <;> cases b <;> simp [hs, Wertung.und, Wertung.nicht]

example : vereinfachtZulaessig ⟨2026, 3, 1⟩ .ja .ja .ja = some .nein := anzeichen_schliessen_aus _ (by decide) _ _

example : vereinfachtZulaessig ⟨2026, 3, 1⟩ .ja .ja .nein = some .ja ∧ vereinfachtZulaessig ⟨2026, 3, 1⟩ .nein .ja .nein = some .nein ∧
    vereinfachtZulaessig ⟨2026, 3, 1⟩ .ja .offen .nein = some .offen ∧ vereinfachtZulaessig ⟨2019, 1, 1⟩ .ja .ja .nein = none := by
  decide

/-! ## § 21f: Verstärkte Sorgfaltspflichten -/

/-- § 21f Abs 4: Liegt ein Zusammenhang mit Geldwäsche „insbesondere“ nahe? Z 1 und 2: Wohnsitz oder Sitz der Person, ihrer
    Vertretung, eines wesentlichen Geschäftspartners, der Treugeberin oder des wirtschaftlichen Eigentümers in einem Staat mit hohem
    Risiko; Z 3: Konto in einem Staat mit erhöhtem Risiko. Die Liste ist nicht abschließend („insbesondere“), sie ergibt nie `nein`. -/
def zusammenhangNaheliegend (stichtag : Datum) (sitzHochrisiko kontoRisikostaat : Bool) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (if sitzHochrisiko || kontoRisikostaat then .ja else .offen)

example : zusammenhangNaheliegend ⟨2026, 3, 1⟩ true false = some .ja ∧ zusammenhangNaheliegend ⟨2026, 3, 1⟩ false true = some .ja ∧
    zusammenhangNaheliegend ⟨2026, 3, 1⟩ false false = some .offen ∧ zusammenhangNaheliegend ⟨2018, 1, 1⟩ true true = none := by decide

/-- § 21f Abs 10: Sind noch angemessene, risikoorientierte Maßnahmen gegen das besondere Risiko einer politisch exponierten Person zu treffen (nicht notwendig die des Abs 7), wenn die Person ihr Amt an `ende` abgegeben hat?
    Bis zwölf Monate danach `ja` („mindestens zwölf Monate“), danach, „bis davon auszugehen ist, dass diese Person kein Risiko
    mehr darstellt“: `keinRisikoMehr` (Wertung). **Lesart:** der Jahrestag zählt noch zur Mindestzeit. `none` vor dem 7. August
    2019, und wenn `tag` früher als das Ausscheiden ist. -/
def pepMassnahmen (ende tag : Datum) (keinRisikoMehr : Wertung) : Option Wertung :=
  if Datum.lt tag geltungAb || Datum.lt tag ende then none
  else some (if Datum.le tag (Datum.plusMonate ende 12) then .ja else Wertung.nicht keinRisikoMehr)

/-- Befund: Nach den zwölf Monaten folgt ohne Wertung weder das Ende noch die Fortdauer der Maßnahmen. -/
theorem pep_nach_zwoelf_monaten_offen (e t : Datum) (hg : Datum.lt t geltungAb = false) (he : Datum.lt t e = false)
    (h : Datum.le t (Datum.plusMonate e 12) = false) : pepMassnahmen e t .offen = some .offen := by
  simp [pepMassnahmen, hg, he, h, Wertung.nicht]

example : pepMassnahmen ⟨2025, 3, 31⟩ ⟨2026, 4, 1⟩ .offen = some .offen :=
  pep_nach_zwoelf_monaten_offen _ _ (by decide) (by decide) (by decide)

/-- Beispiele (Grenzen): am Jahrestag noch `ja`, auch wenn jemand kein Risiko sieht; einen Tag später entscheidet die Wertung. -/
example : pepMassnahmen ⟨2025, 3, 31⟩ ⟨2026, 3, 31⟩ .ja = some .ja ∧ pepMassnahmen ⟨2025, 3, 31⟩ ⟨2026, 4, 1⟩ .ja = some .nein ∧
    pepMassnahmen ⟨2025, 3, 31⟩ ⟨2026, 4, 1⟩ .nein = some .ja ∧ pepMassnahmen ⟨2025, 3, 31⟩ ⟨2025, 3, 30⟩ .ja = none := by decide

/-- § 21f Abs 5 lit a bis d: die zusätzlichen Schritte bei Beziehungen und Transaktionen, an denen Drittländer mit hohem Risiko
    beteiligt sind. -/
inductive Drittlandschritt where
  /-- lit a: zusätzliche Informationen über Kunde, wirtschaftlichen Eigentümer und Art der Beziehung. -/
  | zusatzinformationen
  /-- lit b: Herkunft der Gelder und des Vermögens sowie Gründe der Transaktion. -/
  | herkunft
  /-- lit c: Zustimmung der Führungsebene. -/
  | zustimmungFuehrungsebene
  /-- lit d: verstärkte Überwachung. -/
  | verstaerkteUeberwachung
  deriving DecidableEq, Repr

/-- Die vier Schritte des § 21f Abs 5. -/
def drittlandschritte : List Drittlandschritt :=
  [.zusatzinformationen, .herkunft, .zustimmungFuehrungsebene, .verstaerkteUeberwachung]

/-- § 21f Abs 5: Sind alle vier Schritte getan? `none` vor dem 7. August 2019. -/
def drittlandSchritteVollstaendig (stichtag : Datum) (getan : List Drittlandschritt) : Option Bool :=
  if Datum.lt stichtag geltungAb then none else some (drittlandschritte.all getan.contains)

example : drittlandSchritteVollstaendig ⟨2026, 3, 1⟩ drittlandschritte = some true ∧
    drittlandSchritteVollstaendig ⟨2026, 3, 1⟩ [.zusatzinformationen, .herkunft, .verstaerkteUeberwachung] = some false ∧
    drittlandSchritteVollstaendig ⟨2019, 1, 1⟩ drittlandschritte = none := by decide

/-- § 21f Abs 1: Sind verstärkte Sorgfaltspflichten anzuwenden? lit a (Fälle des Abs 2: verdächtige, komplexe, unüblich große oder
    ungewöhnliche Transaktionen und politisch exponierte Personen), lit b (Niederlassung in einem Drittland mit hohem Risiko),
    Abs 6 Satz 1 (Transaktionen, an denen ein solches Drittland beteiligt ist),
    lit c (auf andere Weise festgestelltes erhöhtes Risiko). -/
def verstaerkt (stichtag : Datum) (fallAbs2 drittlandNiederlassung drittlandBeteiligt : Bool) (erhoehtesRisiko : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (Wertung.oder (Wertung.ofBool (fallAbs2 || drittlandNiederlassung || drittlandBeteiligt)) erhoehtesRisiko)

example : verstaerkt ⟨2026, 3, 1⟩ false true false .nein = some .ja ∧ verstaerkt ⟨2026, 3, 1⟩ false false true .nein = some .ja ∧
    verstaerkt ⟨2026, 3, 1⟩ false false false .nein = some .nein ∧ verstaerkt ⟨2026, 3, 1⟩ false false false .offen = some .offen ∧
    verstaerkt ⟨2026, 3, 1⟩ true false false .nein = some .ja ∧ verstaerkt ⟨2019, 1, 1⟩ true true true .ja = none := by decide

/-! ## § 21g: Vertretung und Handeln auf fremde Rechnung -/

/-- Folgen eines begründeten Verdachts nach § 21g Abs 2, dass die Person nicht auf eigene Rechnung handelt. -/
structure Treuhandfolge where
  /-- Zur Aufforderung: Identität, Identität der Treugeberin oder des Treugebers, Vertretungsberechtigung nachweisen; bei
      juristischen Personen auch die Eigentums- und Kontrollstruktur. Festhalten im Wettbuch. -/
  kontrollstrukturNachzuweisen : Bool
  /-- Dürfen weitere Wetten abgeschlossen oder vermittelt und die Person vermittelt werden? -/
  wettenErlaubt : Bool
  /-- Dürfen Gewinne ausgezahlt werden? -/
  auszahlungErlaubt : Bool
  /-- Ist die Behörde unverzüglich zu informieren? -/
  behoerdeInformieren : Bool
  deriving DecidableEq, Repr

/-- Ergebnis des § 21g Abs 2. -/
inductive TreuhandErgebnis where
  /-- Kein begründeter Verdacht: Abs 2 greift nicht. -/
  | keinVerdacht
  /-- Ob der Nachweis genügt, ist offen. -/
  | offen
  | folge (f : Treuhandfolge)
  deriving DecidableEq, Repr

/-- § 21g Abs 2: `nachweisErbracht` ist die Wertung, ob der Aufforderung nachgekommen wurde und der Nachweis genügt. `none` vor
    dem 7. August 2019. -/
def treuhand (stichtag : Datum) (verdachtFremdeRechnung treugeberJuristisch : Bool) (nachweisErbracht : Wertung) :
    Option TreuhandErgebnis :=
  if Datum.lt stichtag geltungAb then none
  else some (if !verdachtFremdeRechnung then .keinVerdacht
    else match nachweisErbracht with
      | .ja => .folge ⟨treugeberJuristisch, true, true, false⟩
      | .nein => .folge ⟨treugeberJuristisch, false, false, true⟩
      | .offen => .offen)

/-- Ausgewiesen (entfaltet nur `treuhand`): Ohne genügenden Nachweis darf kein Gewinn ausgezahlt werden, und die Behörde ist zu informieren. -/
theorem ohne_nachweis_keine_auszahlung (s : Datum) (hs : Datum.lt s geltungAb = false) (j : Bool) (f : Treuhandfolge)
    (h : treuhand s true j .nein = some (.folge f)) : f.auszahlungErlaubt = false ∧ f.behoerdeInformieren = true := by
  simp [treuhand, hs] at h
  subst h
  exact ⟨rfl, rfl⟩

example : (⟨false, false, false, true⟩ : Treuhandfolge).auszahlungErlaubt = false :=
  (ohne_nachweis_keine_auszahlung ⟨2026, 3, 1⟩ (by decide) false _ (by decide)).1

/-- Beispiele: mit Nachweis bleibt alles erlaubt; bei einer juristischen Person als Treugeberin ist auch die Kontrollstruktur
    nachzuweisen; offener Nachweis bleibt offen. -/
example : treuhand ⟨2026, 3, 1⟩ true true .ja = some (.folge ⟨true, true, true, false⟩) ∧
    treuhand ⟨2026, 3, 1⟩ false true .nein = some .keinVerdacht ∧ treuhand ⟨2026, 3, 1⟩ true false .offen = some .offen ∧
    treuhand ⟨2019, 1, 1⟩ true false .nein = none := by decide

end AustrianLawLean.WrWettG.Sorgfalt
