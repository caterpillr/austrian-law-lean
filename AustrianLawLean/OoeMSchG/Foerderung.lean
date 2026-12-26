import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# O.ö. Musikschulgesetz: Kostenmitwirkung der Gemeinden und Förderung der Gemeindemusikschulen (§§ 5, 8 bis 12, 16 O.ö. MSchG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Oberösterreich (Gesetzesnummer `10000138`, LGBl Nr 28/1977), Stand 26. Dezember 2026: § 5
(`LOO12001492`), § 8 (`LOO12001495`), § 9 (`LOO12001496`), § 10 (`LOO12001497`), § 11 (`LOO12001498`), § 12 (`LOO12001499`), § 16
(`LOO12001503`), alle mit Fassungsbeginn 28. Juni 1977. Quelle: Rechtsinformationssystem des Bundes (RIS), abgerufen am 26. Dezember 2026,
CC BY 4.0.

Zitate:
* **§ 5 Abs 3 O.ö. MSchG:** „Für zum Inventar (Abs. 2) gehörende Instrumente, die nach dem Abschluß eines Vertrages gemäß Abs. 4 von der Gemeinde gekauft oder in anderer Weise beschafft werden, erhält die Gemeinde einen Instrumentenzuschuß des Landes in der Höhe von 55 v.H. der Kauf- bzw. sonstigen Beschaffungskosten, sofern der Musikschulbeirat (§ 13) die Frage, ob die Beschaffung für die Unterrichtserteilung notwendig ist, positiv beurteilt hat.“
* **§ 8 Abs 2 O.ö. MSchG:** „Eine Förderung ist ausgeschlossen, wenn eine Musikschule in einer Gemeinde errichtet wird, in deren Gebiet bereits eine Landesmusikschule besteht.“
* **§ 10 Abs 1 Z 1 O.ö. MSchG:** „einem Personalkostenzuschuß in der Höhe von 55 v.H. des Personalaufwandes für die an einer Musikschule auf einem Aufgabengebiet im Sinne des § 3 tätigen Lehrpersonen einschließlich des Leiters;“
* **§ 10 Abs 3 O.ö. MSchG:** „Der Personalkostenzuschuß für ein Kalenderjahr ist jeweils zum 1. Februar des folgenden Kalenderjahres anhand der Abrechnung für das abgelaufene Kalenderjahr bei der Landesregierung zu beantragen.“ Und: „Der Personalzuschuß ist an dem auf den Antrag folgenden 1. April fällig.“
* **§ 10 Abs 4 Satz 1 O.ö. MSchG:** „Der Instrumentenzuschuß (Abs. 1 Z. 2) ist bei der Landesregierung bis spätestens 1. September im Falle, daß eine Vereinbarung gemäß § 11 nach dem 1. September abgeschlossen wird, bis spätestens 31. Dezember des der beabsichtigten Beschaffung vorangehenden Kalenderjahres zu beantragen.“
* **§ 11 Abs 1 Satz 2 O.ö. MSchG:** „Auf die Gewährung hat die Gemeinde bei Erfüllung der Voraussetzungen nach diesem Gesetz und unbeschadet des § 12 einen Anspruch.“
* **§ 12 Abs 2 O.ö. MSchG:** „Die Förderung darf aus den Gründen des Abs. 1 lit. b nur eingestellt werden, wenn die Gemeinde einer unter Setzung einer angemessenen Frist gestellten Aufforderung seitens des Landes nicht nachgekommen ist.“

Lesarten (der Wortlaut entscheidet sie nicht):
* **„zum 1. Februar“:** bis zu diesem Tag.
* **Fristende an einem freien Tag:** Die Anträge sind privatrechtlich (Förderungsvereinbarung); das Modell rechnet mit der Voreinstellung
  des Zivilrechts (`Regel.zivilrecht`, mit offenem Karfreitag); die Regel ist eine Eingabe der Fristfunktionen. Die Fälligkeiten
  (`personalFaellig`, `instrumentenFaellig`) geben den rechnerischen Tag: Fällt er auf einen Samstag, Sonntag oder Feiertag, ist nach § 903
  ABGB erst am nächsten Werktag zu leisten (nicht gerechnet).
* **Spätere Landesmusikschule:** § 8 Abs 2 spricht vom Errichten der Schule; entsteht die Landesmusikschule später, ist der Ausschluss offen.
* **Ein Monat nach Nachweis:** derselbe Monatstag im Folgemonat (§ 902 Abs 2 ABGB).
* **Angemessenes Entgelt bei privater Vereinbarung:** Es zählt höchstens bis zum gesetzlich errechneten Vergleichsbetrag (Z 2).

Nicht modelliert: § 5 Abs 1, 2, 4 und 5 (Tragung des Aufwands), § 10 Abs 2 Z 1 und 5 (Bestandteile des Personalaufwands, erstes Jahr), die
Verpflichtungen des § 9 im Einzelnen (nur als `verpflichtungenErfuellt`), §§ 13, 14, § 16 (nur die Frage, ob der Nachweis entfällt).

## Geltungsbeginn

Stammfassung seit dem 28. Juni 1977; die Fristprüfungen rechnen erst ab 2000 (Tageszählung), davor ebenfalls
`none`. Gelesen: § 16 (Übergang), §§ 14 und 15.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Norm und Suchworte zum O.ö. Musikschulgesetz; Vermerk in `OoeMSchG/Schulgeld.lean`): Die Treffer
betreffen Abgaben und Gebühren, nicht die Förderung. Die Lesarten sind Lesarten.

## Befunde

* **Personal- und Instrumentenzuschuss sind je 55 %** (ausgewiesen: `personalzuschuss_55`, `instrumentenzuschuss_55`).
* **Wird eine Gemeindemusikschule neben einer bestehenden Landesmusikschule errichtet, ist die Förderung ausgeschlossen, auch wenn alles andere
  erfüllt ist (`errichtung_neben_landesmusikschule_schliesst_aus`).**
* **Ein Verstoß gegen die Verpflichtungen führt erst nach erfolgloser Aufforderung zur Einstellung; der Wegfall der Voraussetzungen sofort
  (`einstellung_nur_nach_aufforderung`).**
-/

-- Modultabelle: §§ 5, 8 bis 12 und 16 O.ö. MSchG (55 % Instrumente und Personal, Ausschluss, Fristen, Einstellung) | `errichtung_neben_landesmusikschule_schliesst_aus`, `einstellung_nur_nach_aufforderung`

namespace AustrianLawLean.OoeMSchG.Foerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Fristende

/-- § 10 Abs 1 Z 1 und 2, § 5 Abs 3: 55 v.H. des Aufwands (Cent), ohne Rundungsvorschrift in Brüchen. -/
def zuschuss55Cent (aufwandCent : Nat) : Rat := (aufwandCent : Rat) * 55 / 100

/-- § 5 Abs 3 (Landesmusikschulen): Instrumentenzuschuss nur für nach dem Vertrag beschaffte Instrumente und nur bei positiver Beurteilung der
    Notwendigkeit durch den Musikschulbeirat. -/
def instrumentenzuschussLandesschule (nachVertrag beiratPositiv : Bool) (kostenCent : Nat) : Rat :=
  if nachVertrag && beiratPositiv then zuschuss55Cent kostenCent else 0

/-- Ausgewiesen: Auswertung der Definition. -/
theorem instrumentenzuschuss_55 (k : Nat) : instrumentenzuschussLandesschule true true k = (k : Rat) * 55 / 100 := rfl

theorem ohne_beirat_kein_zuschuss (v : Bool) (k : Nat) : instrumentenzuschussLandesschule v false k = 0 := by
  simp [instrumentenzuschussLandesschule]

example : instrumentenzuschussLandesschule true true 100000 = 55000 ∧ instrumentenzuschussLandesschule false true 100000 = 0 := by
  decide +kernel

/-- § 10 Abs 2 Z 2: privatrechtliches Entgelt zählt höchstens bis zum Vergleichsbetrag. -/
def entgeltAnrechenbarCent (entgeltCent vergleichsbetragCent : Nat) : Nat := min entgeltCent vergleichsbetragCent

theorem anrechenbar_hoechstens_vergleich (e v : Nat) : entgeltAnrechenbarCent e v ≤ v := Nat.min_le_right _ _

/-- § 10 Abs 2 Z 3 und 4: Ausgleichsbeträge für zur Verfügung gestellte Lehrpersonen: erhaltene abziehen, geleistete zuzählen. -/
def personalaufwandCent (aufwandCent erhaltenerAusgleichCent geleisteterAusgleichCent : Nat) : Nat :=
  aufwandCent + geleisteterAusgleichCent - erhaltenerAusgleichCent

example : personalaufwandCent 1000000 100000 50000 = 950000 ∧ entgeltAnrechenbarCent 3000 2500 = 2500
    ∧ entgeltAnrechenbarCent 2000 2500 = 2000 := by decide

/-- § 10 Abs 1 Z 1: Personalkostenzuschuss 55 v.H. des Personalaufwands. -/
def personalzuschussCent (personalaufwand : Nat) : Rat := zuschuss55Cent personalaufwand

/-- Ausgewiesen: Auswertung der Definition. -/
theorem personalzuschuss_55 (p : Nat) : personalzuschussCent p = (p : Rat) * 55 / 100 := rfl

example : personalzuschussCent 1000000 = 550000 := by decide +kernel

/-- § 8 Abs 1 und 2: Voraussetzungen der Förderung. -/
structure Schule where
  traegerGemeinde : Bool
  privatschulgesetzEntsprochen : Bool
  aufgabenParagraph3 : Bool
  imMusikschulplan : Bool
  /-- Bei Errichtung der Schule bestand in der Gemeinde bereits eine Landesmusikschule (§ 8 Abs 2). -/
  landesmusikschuleBeiErrichtung : Bool
  /-- Heute besteht in der Gemeinde eine Landesmusikschule. -/
  landesmusikschuleHeute : Bool

/-- § 8: ‚nein‘, wenn eine Voraussetzung des Abs 1 fehlt oder die Schule neben einer bestehenden Landesmusikschule errichtet wird. Entsteht die
    Landesmusikschule erst später, sagt Abs 2 nichts: ‚offen‘. -/
def grundvoraussetzungen (s : Schule) : Wertung :=
  if !(s.traegerGemeinde && s.privatschulgesetzEntsprochen && s.aufgabenParagraph3 && s.imMusikschulplan)
      || s.landesmusikschuleBeiErrichtung then .nein
  else if s.landesmusikschuleHeute then .offen
  else .ja

theorem errichtung_neben_landesmusikschule_schliesst_aus (s : Schule) (h : s.landesmusikschuleBeiErrichtung = true) :
    grundvoraussetzungen s = .nein := by
  simp [grundvoraussetzungen, h]

/-- § 11 Abs 1: Anspruch auf Förderung bei Erfüllung der Voraussetzungen (§ 8), Übernahme der Verpflichtungen (§ 9) und Antrag. -/
def anspruch (s : Schule) (verpflichtungenUebernommen beantragt : Bool) : Wertung :=
  if verpflichtungenUebernommen && beantragt then grundvoraussetzungen s else .nein

theorem anspruch_verlangt_antrag (s : Schule) (v : Bool) : anspruch s v false = .nein := by
  simp [anspruch]

example : anspruch ⟨true, true, true, true, false, false⟩ true true = .ja ∧ anspruch ⟨true, true, true, true, true, true⟩ true true = .nein
    ∧ anspruch ⟨true, true, true, true, false, true⟩ true true = .offen ∧ anspruch ⟨false, true, true, true, false, false⟩ true true = .nein
    ∧ anspruch ⟨true, false, true, true, false, false⟩ true true = .nein ∧ anspruch ⟨true, true, false, true, false, false⟩ true true = .nein
    ∧ anspruch ⟨true, true, true, false, false, false⟩ true true = .nein
    ∧ anspruch ⟨true, true, true, true, false, false⟩ false true = .nein := by decide

/-- § 10 Abs 1 Z 2: Instrumentenzuschuss an die Gemeindemusikschule, 55 v.H., nur für notwendige Instrumente des Inventars, die nach Abschluss
    der Vereinbarung beschafft werden. -/
def instrumentenzuschussGemeindeschule (nachVereinbarung notwendig : Bool) (aufwandCent : Nat) : Rat :=
  if nachVereinbarung && notwendig then zuschuss55Cent aufwandCent else 0

example : instrumentenzuschussGemeindeschule true true 100000 = 55000
    ∧ instrumentenzuschussGemeindeschule false true 100000 = 0 ∧ instrumentenzuschussGemeindeschule true false 100000 = 0 := by
  decide +kernel

/-- Stand der Aufforderung bei einem Verstoß gegen die Verpflichtungen des § 9. -/
inductive Aufforderung where
  | keine
  /-- gestellt, die angemessene Frist läuft noch. -/
  | fristLaeuft
  /-- nach Fristablauf nicht nachgekommen. -/
  | nichtNachgekommen
  | nachgekommen
  deriving DecidableEq, Repr

/-- § 12: Ist die Förderung einzustellen? Fehlen die Voraussetzungen des § 8 (lit a), ja. Bei einem Verstoß gegen § 9 (lit b) nur nach
    erfolgloser Aufforderung mit angemessener Frist (Abs 2). -/
def einzustellen (voraussetzungenNach8 verpflichtungVerletzt : Bool) (a : Aufforderung) : Bool :=
  !voraussetzungenNach8 || (verpflichtungVerletzt && a == .nichtNachgekommen)

theorem einstellung_nur_nach_aufforderung (a : Aufforderung) (h : einzustellen true true a = true) : a = .nichtNachgekommen := by
  cases a <;> simp [einzustellen] at h ⊢

theorem wegfall_der_voraussetzungen_genuegt (v : Bool) (a : Aufforderung) : einzustellen false v a = true := by
  simp [einzustellen]

example : einzustellen true true .fristLaeuft = false ∧ einzustellen true true .nichtNachgekommen = true
    ∧ einzustellen true false .nichtNachgekommen = false := by decide

/-! ## Fristen (§ 10 Abs 3 und 4) -/

/-- § 10 Abs 3: Der Personalkostenzuschuss für `kalenderjahr` ist bis zum 1. Februar des folgenden Jahres zu beantragen; rechtzeitig am
    Antragstag `antrag`. Ein früher Antrag gilt nicht als verspätet; dass die Abrechnung des Jahres schon
    vorliegt, ist angenommen. Die Tageszählung trägt erst ab 2000: liegt der Antrag oder das Fristende davor, `none` (nicht gerechnet). -/
def personalantragRechtzeitig (regel : Regel) (kalenderjahr : Nat) (antrag : Datum) : Option Wertung :=
  if Datum.le ⟨2000, 1, 1⟩ antrag && 2000 ≤ kalenderjahr + 1 then
    some ((regel.ende argKalender (Datum.toTag ⟨kalenderjahr + 1, 2, 1⟩)).rechtzeitig antrag.toTag)
  else none

/-- § 10 Abs 3 Satz 3: fällig an dem auf den Antrag folgenden 1. April: der erste 1. April nach dem Antragstag (rechnerischer Tag, ohne
    Verschiebung nach § 903 ABGB). -/
def personalFaellig (antrag : Datum) : Datum :=
  if Datum.lt antrag ⟨antrag.jahr, 4, 1⟩ then ⟨antrag.jahr, 4, 1⟩ else ⟨antrag.jahr + 1, 4, 1⟩

/-- § 10 Abs 4 Satz 1: rechnerisch letzter Antragstag für den Instrumentenzuschuss zu einer Beschaffung im Jahr `beschaffungsjahr`: der
    1. September des Vorjahres, bei einer Vereinbarung nach dem 1. September der 31. Dezember des Vorjahres. -/
def instrumentenAntragBis (beschaffungsjahr : Nat) (vereinbarungNachSeptember : Bool) : Datum :=
  if vereinbarungNachSeptember then ⟨beschaffungsjahr - 1, 12, 31⟩ else ⟨beschaffungsjahr - 1, 9, 1⟩

/-- § 10 Abs 4: rechtzeitig am Antragstag `antrag`; wie beim Personalantrag `none`, wenn Antrag oder Fristende vor 2000 liegen. -/
def instrumentenAntragRechtzeitig (regel : Regel) (beschaffungsjahr : Nat) (vereinbarungNachSeptember : Bool) (antrag : Datum) : Option Wertung :=
  if Datum.le ⟨2000, 1, 1⟩ antrag && 2001 ≤ beschaffungsjahr then
    some ((regel.ende argKalender (instrumentenAntragBis beschaffungsjahr vereinbarungNachSeptember).toTag).rechtzeitig antrag.toTag)
  else none

/-- § 10 Abs 4 Satz 3: fällig einen Monat nach dem Nachweis der Zahlung (rechnerischer Tag, ohne Verschiebung nach § 903 ABGB). -/
def instrumentenFaellig (nachweisAm : Datum) : Datum := nachweisAm.plusMonate 1

example : personalFaellig ⟨2027, 2, 1⟩ = ⟨2027, 4, 1⟩ ∧ personalFaellig ⟨2027, 3, 31⟩ = ⟨2027, 4, 1⟩
    ∧ personalFaellig ⟨2027, 4, 1⟩ = ⟨2028, 4, 1⟩ := by decide +kernel

/-- Beispiel: Der 1. Februar 2027 ist ein Montag; der 2. Februar ist verspätet. -/
example : personalantragRechtzeitig .zivilrecht 2026 ⟨2027, 2, 1⟩ = some .ja ∧ personalantragRechtzeitig .zivilrecht 2026 ⟨2027, 2, 2⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Der 1. Februar 2026 ist ein Sonntag: Montag, der 2. Februar, ist noch rechtzeitig. -/
example : personalantragRechtzeitig .zivilrecht 2025 ⟨2026, 2, 2⟩ = some .ja ∧ personalantragRechtzeitig .zivilrecht 2025 ⟨2026, 2, 3⟩ = some .nein := by
  decide +kernel

/-- Grenze der Tageszählung: Vor 2000 wird nicht gerechnet. -/
example : personalantragRechtzeitig .zivilrecht 1998 ⟨2000, 1, 3⟩ = none ∧ personalantragRechtzeitig .zivilrecht 1999 ⟨1999, 12, 31⟩ = none
    ∧ instrumentenAntragRechtzeitig .zivilrecht 2000 false ⟨2000, 1, 3⟩ = none := by decide +kernel

example : instrumentenAntragBis 2028 false = ⟨2027, 9, 1⟩ ∧ instrumentenAntragBis 2028 true = ⟨2027, 12, 31⟩ := by decide

example : instrumentenAntragRechtzeitig .zivilrecht 2028 false ⟨2027, 9, 1⟩ = some .ja
    ∧ instrumentenAntragRechtzeitig .zivilrecht 2028 false ⟨2027, 9, 2⟩ = some .nein
    ∧ instrumentenAntragRechtzeitig .zivilrecht 2028 true ⟨2027, 12, 31⟩ = some .ja := by decide +kernel

example : instrumentenFaellig ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ := by decide +kernel

/-- § 16: Lehrpersonen (auch Leiter), die beim Inkrafttreten an einer Musikschule in Oberösterreich tätig waren und diese Tätigkeit
    zumindest seit dem 1. März 1977 ausgeübt haben, brauchen für die Weiterverwendung keinen besonderen Befähigungsnachweis. -/
def nachweisEntfaellt (beiInkrafttretenTaetig : Bool) (taetigSeit : Datum) : Bool :=
  beiInkrafttretenTaetig && Datum.le taetigSeit ⟨1977, 3, 1⟩

example : nachweisEntfaellt true ⟨1977, 3, 1⟩ = true ∧ nachweisEntfaellt true ⟨1977, 3, 2⟩ = false
    ∧ nachweisEntfaellt false ⟨1970, 1, 1⟩ = false := by decide

end AustrianLawLean.OoeMSchG.Foerderung
