import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Gültigkeitsdauer und Nachweisfristen im Güterbeförderungsgesetz 1995 (GütbefG)

Fassung: RIS, Gesamtfassung des Güterbeförderungsgesetzes 1995 (Gesetzesnummer 10007643), Stand 21. Dezember 2026.
Dokumentnummern aus der Titelsuche des RIS (`NOR…`): § 5 `NOR40278984`, § 3 `NOR40270523`, § 7a `NOR40270527`, § 7b `NOR40147544`, § 26 `NOR40270545`, § 28 `NOR40270542`,
Kopf § 0 `NOR11007775` (BGBl. Nr. 593/1995). CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 5 Abs 1a Satz 1:** „Die in Abs. 1 genannten Voraussetzungen sind der zur Erteilung der Konzession zuständigen Behörde alle zehn Jahre ab Erteilung der Konzession nachzuweisen.“
* **§ 7a Abs 2:** „Die Gemeinschaftslizenz wird für die Dauer von zehn Jahren ausgestellt.“
* **§ 5 Abs 1a Satz 2:** „Überprüfungen im Rahmen der Erteilung einer Gemeinschaftslizenz gemäß Art. 6 in Verbindung mit Art. 4 der Verordnung (EG) Nr. 1072/09 gelten als Überprüfung der Voraussetzungen gemäß Abs. 1 Z 1 bis 4.“
* **§ 7a Abs 5:** „die Gewerbeberechtigung gemäß § 85 GewO 1994 endigt oder“ (Z 1; oder die Konzession wird nach Z 2 entzogen: dann ist die Lizenz abzugeben)
* **§ 7b Abs 2:** „Die Fahrerbescheinigung wird für die Dauer von fünf Jahren ausgestellt.“
* **§ 26 Abs 12:** „Vor dem Inkrafttreten dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. I Nr. 41/2025 ausgestellte Gemeinschaftslizenzen behalten ihr Gültigkeitsdatum.“

§ 5 Abs 1a, § 7a Abs 2 und § 26 Abs 12 in der Fassung von BGBl. I Nr. 41/2025 sind nach § 28 Abs 8 mit Ablauf des Tages der
Kundmachung dieses Gesetzes in Kraft getreten; in der Fassung des RIS ab 25. Juli 2025. Davor verlangte § 5 Abs 1a den
Nachweis alle fünf Jahre ab Erteilung; diese Regel steht im Text seit 11. August 2001 (Fassung `NOR40022563`; die Fassung
davor hatte keinen Abs 1a).

## Rechtsprechung

Abgefragt am 22. Dezember 2026 beim VwGH: Rechtssätze zur Norm ‚GütbefG‘ § 5 (65 Treffer; von den zehn neuesten Entscheidungen je ein
Rechtssatz gelesen, die weiteren nicht), § 7a (keine Treffer), § 7b (ein Treffer, zur Fahrtunterbrechung) und § 26 (vier Treffer, zu
Übergangsfragen früherer Fassungen); Entscheidungstexte zu den Suchwörtern ‚Gemeinschaftslizenz‘ (95 Treffer) und
‚Fahrerbescheinigung‘ (41 Treffer), davon nur ein Teil der neuesten angesehen. Im Gelesenen steht nichts zur
Gültigkeitsdauer, zur Befristung, zur Abgabepflicht oder zum Nachweis alle zehn Jahre. Die übrigen Treffer sind nicht
gelesen. Eine Suche in der Justiz am 21. Dezember 2026 ergab keine Treffer, doch die Suchform war nicht geklärt. Andere
Gerichte: nicht abgefragt. **Keine Rechtsprechungssätze in diesem Modul.**

## Befunde

* **Alte Gemeinschaftslizenzen behalten ihr Datum (Wortlaut; `altlizenz_behaelt_datum` entfaltet nur die Definition):** Die zehn
  Jahre des § 7a Abs 2 gelten nur für Lizenzen, die ab dem 25. Juli 2025 ausgestellt wurden. Ältere behalten ihr Gültigkeitsdatum
  (§ 26 Abs 12); ohne Kenntnis dieses Datums ist das Ergebnis `datumUnbekannt`.
* **Abgabepflicht vor Befristung (Wortlaut; `abgabe_vor_befristung` entfaltet nur die Definition):** Endet die Gewerbeberechtigung
  oder wird die Konzession wegen fehlender Voraussetzungen entzogen, ist die Lizenz abzugeben (§ 7a Abs 5), auch innerhalb der
  zehn Jahre. Der Fall des § 3 Abs 2a ist von § 7a Abs 5 ausgenommen; wird der Konzessionsumfang eingeschränkt, sind aber die
  überzähligen beglaubigten Abschriften nach § 3 Abs 2a Satz 3 unverzüglich abzugeben.
* **Am Jahrestag offen:** Bis zum Tag vor dem zehnten (Fahrerbescheinigung: fünften) Jahrestag der Ausstellung liegt ein Dokument
  sicher in der Befristung. Am Jahrestag selbst ist es offen: § 902 Abs 2 ABGB, der eine Frist mit dem Tag enden lässt, ‚welcher
  nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht‘, spricht dafür, dass es dann noch gilt (nähere Lesart),
  § 902 regelt aber Fristen, nicht die Gültigkeit eines Dokuments.
* **Nachweis bei alten Konzessionen (`nachweis_alte_konzession_lesarten`):** Für Konzessionen von vor dem 25. Juli 2025 sind die
  Termine davor nach fünf Jahren zu rechnen. Welcher Termin nach der Novelle zuerst gilt, sagt kein Übergangsrecht: Liest man
  zehn Jahre ab Erteilung, ist es der nächste zehnte, zwanzigste … Jahrestag; liest man zehn Jahre nach dem letzten
  Fünfjahresnachweis, ist es der danach. Wo beide Lesarten auseinandergehen, ist offen.

**Annahmen:** (1) Alle Daten sind gültige Kalendertage. (2) Jahre sind Kalenderjahre ab dem Ausstellungs- bzw.
Erteilungstag (§ 902 Abs 2 ABGB als Zählweise); der 29. Februar wird in Jahren ohne ihn zum 28. Februar. (3) Die Befristung
eines Dokuments ist ein bloßer Zeitablauf und verschiebt sich nicht; die Frist zum Nachweis ist eine Handlungsfrist (§ 903 ABGB,
Art 5 EuFrÜb, Lesart). (4) Vor dem 11. August 2001 ist keine Fälligkeit geprüft (offen).

## Nicht modelliert

* Die Voraussetzungen des § 5 Abs 1 Z 1 bis 4 selbst, § 5 Abs 1b bis 9 und § 5a, die Erteilung nach § 7.
* Die Abgabe der überzähligen Abschriften bei eingeschränktem Konzessionsumfang (§ 3 Abs 2a Satz 3), § 7a Abs 4.
* Die Rückerstattung der Fahrerbescheinigung, wenn ihre Voraussetzungen wegfallen (§ 7b Abs 3): `befristung`
  sagt nur etwas über die Befristung, nicht, ob die Bescheinigung noch verwendet werden darf.
* Die Gestaltung der Dokumente und die Seriennummern (§ 7a Abs 3).
* Die Nachfrist für die finanzielle Leistungsfähigkeit, die die frühere Fassung des § 5 Abs 1a vorsah.
* Der übrige Übergang nach § 26, vor allem, welche alten Berechtigungen als Konzessionen nach diesem Gesetz gelten (Abs 1, 3, 5,
  10 und 11).
* Anwendungsbereich, Konzessionspflicht und Umfang der Konzession (§§ 1 bis 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 1a, 7a Abs 2 und 5, 7b Abs 2, 26 Abs 12 GütbefG | `nachweis_alte_konzession_lesarten`, `befristung_jahrestag`

namespace AustrianLawLean.GuetbefG.Gueltigkeitsdauer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Gültigkeitsdauer der Gemeinschaftslizenz in Jahren (§ 7a Abs 2). -/
def gemeinschaftslizenzDauer : Nat := 10

/-- Gültigkeitsdauer der Fahrerbescheinigung in Jahren (§ 7b Abs 2). -/
def fahrerbescheinigungDauer : Nat := 5

/-- Tag des Inkrafttretens von BGBl. I Nr. 41/2025 (§ 28 Abs 8; Fassung des RIS ab diesem Tag). -/
def stichtagNovelle : Datum := ⟨2025, 7, 25⟩

/-- Tag, ab dem § 5 Abs 1a im Text steht (Fassung `NOR40022563`). -/
def stichtagFuenfjahresRegel : Datum := ⟨2001, 8, 11⟩

/-- Liegt der Tag `tag` in der Befristung eines am `ausgestellt` mit der Dauer `jahre` ausgestellten Dokuments? Vor der
Ausstellung nicht; am Jahrestag offen (§ 902 Abs 2 ABGB spricht für ‚noch gültig‘, regelt aber Fristen); bloßer Zeitablauf,
keine Verschiebung. Sagt nichts über ein früheres Ende. -/
def befristung (ausgestellt : Datum) (jahre : Nat) (tag : Datum) : Wertung :=
  if Datum.lt tag ausgestellt then .nein
  else if Datum.lt tag (ausgestellt.plusJahre jahre) then .ja
  else if tag = ausgestellt.plusJahre jahre then .offen
  else .nein

/-- Grenzen: ausgestellt am 31. Jänner 2026 (Lizenz bis 2036, Fahrerbescheinigung bis 2031), Prüfung am 1. Jänner 2036 und
2031; der Vortag des Jahrestages, der Jahrestag und der Tag danach; Ausstellung am 29. Februar. -/
theorem befristung_jahrestag :
    befristung ⟨2026, 1, 31⟩ gemeinschaftslizenzDauer ⟨2036, 1, 1⟩ = .ja ∧
    befristung ⟨2026, 1, 31⟩ fahrerbescheinigungDauer ⟨2031, 1, 1⟩ = .ja ∧
    befristung ⟨2026, 1, 31⟩ fahrerbescheinigungDauer ⟨2031, 1, 30⟩ = .ja ∧
    befristung ⟨2026, 1, 31⟩ fahrerbescheinigungDauer ⟨2031, 1, 31⟩ = .offen ∧
    befristung ⟨2026, 1, 31⟩ fahrerbescheinigungDauer ⟨2031, 2, 1⟩ = .nein ∧
    befristung ⟨2026, 1, 31⟩ fahrerbescheinigungDauer ⟨2026, 1, 30⟩ = .nein ∧
    befristung ⟨2026, 1, 31⟩ fahrerbescheinigungDauer ⟨2026, 1, 31⟩ = .ja ∧
    befristung ⟨2028, 2, 29⟩ fahrerbescheinigungDauer ⟨2033, 2, 28⟩ = .offen := by
  decide

/-- Eine Gemeinschaftslizenz: Ausstellungstag und, für Lizenzen von vor der Novelle, der letzte Tag der Gültigkeit laut
Urkunde (`none`: nicht bekannt; bei neueren Lizenzen ohne Bedeutung). -/
structure Lizenz where
  ausgestellt : Datum
  gueltigBis : Option Datum
  deriving DecidableEq, Repr

/-- Stand einer Gemeinschaftslizenz an einem Tag. -/
inductive LizenzStand where
  | innerhalbDerBefristung
  | ausserhalbDerBefristung
  /-- § 7a Abs 5: bei der Konzessionsbehörde abzugeben. -/
  | abzugeben
  | datumUnbekannt
  /-- Am Jahrestag der Ausstellung. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 7a Abs 2 und 5, 26 Abs 12 GütbefG. `abgabegrund`: Die Gewerbeberechtigung hat nach § 85 GewO 1994 geendet oder die
Konzession wurde wegen Nichterfüllung der Voraussetzungen des § 5 Abs 1 entzogen (nicht der Fall des § 3 Abs 2a, den § 7a Abs 5
ausnimmt; dort gilt die Abgabepflicht des § 3 Abs 2a Satz 3 für die überzähligen Abschriften). Das steht vor der Befristung. -/
def lizenzStand (l : Lizenz) (abgabegrund : Bool) (tag : Datum) : LizenzStand :=
  if abgabegrund then .abzugeben
  else if Datum.lt l.ausgestellt stichtagNovelle then
    match l.gueltigBis with
    | some bis =>
      if Datum.le l.ausgestellt tag && Datum.le tag bis then .innerhalbDerBefristung else .ausserhalbDerBefristung
    | none => .datumUnbekannt
  else match befristung l.ausgestellt gemeinschaftslizenzDauer tag with
    | .ja => .innerhalbDerBefristung
    | .nein => .ausserhalbDerBefristung
    | .offen => .offen

/-- Folgt unmittelbar aus der Definition. § 26 Abs 12: Bei einer alten Lizenz entscheidet ihr Datum, nicht die Dauer von zehn
Jahren. -/
theorem altlizenz_behaelt_datum (ausgestellt bis tag : Datum) (h1 : Datum.lt ausgestellt stichtagNovelle = true)
    (h2 : Datum.le ausgestellt tag = true) :
    lizenzStand ⟨ausgestellt, some bis⟩ false tag = .innerhalbDerBefristung ↔ Datum.le tag bis = true := by
  simp [lizenzStand, h1, h2]

/-- Beispiel zum Satz: Eine alte Lizenz bis 31. Jänner 2030 ist am 1. März 2030 nicht mehr im Zeitraum. -/
example : lizenzStand ⟨⟨2020, 2, 1⟩, some ⟨2030, 1, 31⟩⟩ false ⟨2030, 3, 1⟩ ≠ .innerhalbDerBefristung :=
  fun h => absurd ((altlizenz_behaelt_datum ⟨2020, 2, 1⟩ ⟨2030, 1, 31⟩ ⟨2030, 3, 1⟩ (by decide) (by decide)).1 h) (by decide)

/-- Ausgewiesen (entfaltet nur die Definition). § 7a Abs 5: Besteht ein Abgabegrund, kommt es auf Ausstellung und Tag nicht an. -/
theorem abgabe_vor_befristung (l : Lizenz) (tag : Datum) : lizenzStand l true tag = .abzugeben := by
  simp [lizenzStand]

/-- Beispiel zum Satz: innerhalb der zehn Jahre und trotzdem abzugeben. -/
example : lizenzStand ⟨⟨2026, 1, 1⟩, none⟩ true ⟨2026, 2, 1⟩ = .abzugeben := abgabe_vor_befristung _ _

/-- Alle Ausgänge und beide Seiten der Grenzen: Der 24. Juli 2025 ist noch alt, der 25. neu; eine alte Lizenz vor der
Ausstellung und nach ihrem letzten Tag außerhalb, ohne Datum unbekannt; eine neue am Jahrestag offen. -/
theorem lizenz_grenzen :
    lizenzStand ⟨⟨2025, 7, 24⟩, none⟩ false ⟨2026, 1, 1⟩ = .datumUnbekannt ∧
    lizenzStand ⟨⟨2025, 7, 25⟩, none⟩ false ⟨2026, 1, 1⟩ = .innerhalbDerBefristung ∧
    lizenzStand ⟨⟨2026, 1, 31⟩, none⟩ false ⟨2036, 1, 1⟩ = .innerhalbDerBefristung ∧
    lizenzStand ⟨⟨2026, 1, 31⟩, none⟩ false ⟨2036, 1, 31⟩ = .offen ∧
    lizenzStand ⟨⟨2026, 1, 31⟩, none⟩ false ⟨2036, 2, 1⟩ = .ausserhalbDerBefristung ∧
    lizenzStand ⟨⟨2020, 2, 1⟩, some ⟨2030, 1, 31⟩⟩ false ⟨2030, 1, 31⟩ = .innerhalbDerBefristung ∧
    lizenzStand ⟨⟨2020, 2, 1⟩, some ⟨2030, 1, 31⟩⟩ false ⟨2030, 2, 1⟩ = .ausserhalbDerBefristung ∧
    lizenzStand ⟨⟨2020, 2, 1⟩, some ⟨2030, 1, 31⟩⟩ false ⟨2020, 1, 31⟩ = .ausserhalbDerBefristung := by
  decide

/-! ## Nachweis der Konzessionsvoraussetzungen (§ 5 Abs 1a) -/

/-- Die größte Vielfachzahl `m` von fünf Jahren, deren Jahrestag der Erteilung vor dem Inkrafttreten der Novelle liegt: der
letzte Fünfjahresnachweis davor (0: keiner). -/
def letzterFuenfjahresTermin (erteilt : Datum) : Nat :=
  let m := 5 * ((stichtagNovelle.jahr - erteilt.jahr) / 5)
  if Datum.lt (erteilt.plusJahre m) stichtagNovelle then m else m - 5

/-- Konzession vom 25. Juli 2015: der zehnte Jahrestag ist der Tag der Novelle, der letzte Fünfjahresnachweis davor also der
fünfte; 2001 erteilt: der zwanzigste. -/
theorem letzter_fuenfjahres_termin_grenzen :
    letzterFuenfjahresTermin ⟨2015, 7, 25⟩ = 5 ∧ letzterFuenfjahresTermin ⟨2001, 1, 1⟩ = 20 := by
  decide

/-- **Ist der `jahre`-te Jahrestag der Erteilung ein Fälligkeitstag eines Nachweises?** § 5 Abs 1a Satz 1. Vor dem 25. Juli 2025
alle fünf Jahre (vor dem 11. August 2001 offen). Danach alle zehn Jahre; für Konzessionen von vor der Novelle gibt es zwei
Lesarten, ab Erteilung oder ab dem letzten Fünfjahresnachweis: offen, wo sie auseinandergehen. -/
def nachweisFaelligAm (erteilt : Datum) (jahre : Nat) : Wertung :=
  if jahre = 0 || jahre % 5 != 0 then .nein
  else if Datum.lt (erteilt.plusJahre jahre) stichtagFuenfjahresRegel then .offen
  else if Datum.lt (erteilt.plusJahre jahre) stichtagNovelle then .ja
  else if Datum.le stichtagNovelle erteilt then (if jahre % 10 = 0 then .ja else .nein)
  else if jahre % 10 = 0 then
    (if (jahre - letzterFuenfjahresTermin erteilt) % 10 = 0 then .ja else .offen)
  else (if (jahre - letzterFuenfjahresTermin erteilt) % 10 = 0 then .offen else .nein)

/-- Ist der Nachweis, der am Jahrestag fällig ist, am Tag `tag` noch rechtzeitig (Handlungsfrist: § 903 ABGB, Art 5 EuFrÜb)? -/
def nachweisInFrist (erteilt : Datum) (jahre : Nat) (tag : Datum) : Wertung :=
  inFrist (argKalender .offen) (erteilt.plusJahre jahre) tag

/-- Konzessionen ab dem 25. Juli 2025: fällig sind genau die Vielfachen von zehn Jahren (nach dem 11. August 2001). -/
theorem nachweis_neue_konzession_gdw (erteilt : Datum) (jahre : Nat) (h : Datum.le stichtagNovelle erteilt = true)
    (h1 : Datum.lt (erteilt.plusJahre jahre) stichtagFuenfjahresRegel = false)
    (h2 : Datum.lt (erteilt.plusJahre jahre) stichtagNovelle = false) :
    nachweisFaelligAm erteilt jahre = .ja ↔ jahre ≠ 0 ∧ jahre % 10 = 0 := by
  unfold nachweisFaelligAm
  by_cases h0 : jahre = 0
  · simp [h0]
  by_cases h5 : jahre % 5 = 0
  · simp only [h0, h5, h, h1, h2, decide_false, Bool.false_or, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, ne_eq,
      not_false_eq_true, true_and]
    split <;> simp_all
  · have h10 : jahre % 10 ≠ 0 := by omega
    simp [h0, h5, h10]

/-- Beispiel zum Satz: Erteilung am 1. September 2025, erster Nachweis nach zehn Jahren. -/
example : nachweisFaelligAm ⟨2025, 9, 1⟩ 10 = .ja :=
  (nachweis_neue_konzession_gdw ⟨2025, 9, 1⟩ 10 (by decide) (by decide) (by decide)).2 (by omega)

/-- **Alte Konzessionen.** Erteilt am 15. Jänner 2019: Fünfjahresnachweis am 15. Jänner 2024; danach ist der zehnte Jahrestag
2029 offen (ab Erteilung oder zehn Jahre nach 2024), der 15. 2034 offen, 2039 ebenfalls. Erteilt am 1. September 2022 (kein
Fünfjahrestermin vor der Novelle): beide Lesarten geben zehn Jahre. -/
theorem nachweis_alte_konzession_lesarten :
    nachweisFaelligAm ⟨2019, 1, 15⟩ 5 = .ja ∧
    nachweisFaelligAm ⟨2019, 1, 15⟩ 10 = .offen ∧
    nachweisFaelligAm ⟨2019, 1, 15⟩ 15 = .offen ∧
    nachweisFaelligAm ⟨2022, 9, 1⟩ 5 = .nein ∧
    nachweisFaelligAm ⟨2022, 9, 1⟩ 10 = .ja ∧
    nachweisFaelligAm ⟨2014, 3, 1⟩ 10 = .ja ∧
    -- letzter Fünfjahresnachweis nach zehn Jahren (2024): beide Lesarten geben 2034
    nachweisFaelligAm ⟨2014, 3, 1⟩ 20 = .ja ∧
    nachweisFaelligAm ⟨2014, 3, 1⟩ 15 = .nein := by
  decide

/-- Grenzen der Regeländerung: vor 2001 offen; der 11. August 2001 gilt; ein Jahrestag am 24. Juli 2025 ist noch nach
fünf Jahren fällig, am 25. nach neuem Recht; keine Vielfachen von fünf und null sind nie fällig. -/
theorem nachweis_stichtage :
    nachweisFaelligAm ⟨1996, 8, 10⟩ 5 = .offen ∧
    nachweisFaelligAm ⟨1996, 8, 11⟩ 5 = .ja ∧
    nachweisFaelligAm ⟨2020, 7, 24⟩ 5 = .ja ∧
    nachweisFaelligAm ⟨2020, 7, 25⟩ 5 = .nein ∧
    nachweisFaelligAm ⟨2015, 7, 25⟩ 10 = .offen ∧
    nachweisFaelligAm ⟨2015, 7, 24⟩ 10 = .ja ∧
    nachweisFaelligAm ⟨2025, 7, 25⟩ 10 = .ja ∧
    nachweisFaelligAm ⟨2025, 7, 25⟩ 5 = .nein ∧
    nachweisFaelligAm ⟨2019, 1, 15⟩ 7 = .nein ∧
    nachweisFaelligAm ⟨2019, 1, 15⟩ 0 = .nein := by
  decide

/-- Der Nachweis am Jahrestag 1. Jänner 2034 (Sonntag, Feiertag) ist bis zum Montag, 2. Jänner, rechtzeitig. Fällt der
Jahrestag auf den Karfreitag (11. April 2031), ist der Dienstag nach Ostern offen. -/
theorem nachweis_in_frist_grenze :
    nachweisInFrist ⟨2024, 1, 1⟩ 10 ⟨2034, 1, 2⟩ = .ja ∧ nachweisInFrist ⟨2024, 1, 1⟩ 10 ⟨2034, 1, 3⟩ = .nein ∧
    nachweisInFrist ⟨2021, 4, 11⟩ 10 ⟨2031, 4, 15⟩ = .offen := by
  decide +kernel

/-- Ist der fällige Nachweis noch zu erbringen? Ohne Überprüfung im Lizenzverfahren ja (§ 5 Abs 1a Satz 1), ebenso, wenn
Abstellplätze nachzuweisen sind (Konzession nach § 1 Abs 1 Z 1; Satz 2 erfasst nur Abs 1 Z 1 bis 4). Sonst sagt der Text
nicht, ob die Überprüfung (§ 5 Abs 1a Satz 2) diesen Nachweis ersetzt: offen. -/
def nachweisNoetig (ueberprueftImLizenzverfahren abstellplaetzeErforderlich : Bool) : Wertung :=
  if ueberprueftImLizenzverfahren && !abstellplaetzeErforderlich then .offen else .ja

example : nachweisNoetig false false = .ja ∧ nachweisNoetig true false = .offen ∧
    nachweisNoetig true true = .ja ∧ nachweisNoetig false true = .ja := by decide

end AustrianLawLean.GuetbefG.Gueltigkeitsdauer
