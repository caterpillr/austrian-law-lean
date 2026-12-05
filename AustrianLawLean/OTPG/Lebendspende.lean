import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.OTPG.Grundsaetze

/-!
# Lebendspende: Alter, Aufklärung, Einwilligung und Nachsorge (§§ 4, 8, 9 OTPG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Organtransplantationsgesetz (OTPG,
Gesetzesnummer 20008119): § 4 (`NOR40277942`), § 8 (`NOR40144657`), § 9 (`NOR40144658`). Anschluss:
§ 21 Abs 2 ABGB (Minderjährigkeit, `ABGB/Geschaeftsfaehigkeit.lean`), §§ 902, 903 ABGB
(Lebensalter, `Grundlagen/Lebensalter.lean`), § 24 Abs 2 ABGB (Entscheidungsfähigkeit, siehe
`ABGB/Erwachsenenschutz.lean`).

Zitate:
* **§ 4 Abs 1 OTPG:** „Organe dürfen nur freiwillig und unentgeltlich gespendet werden.“
* **§ 8 Abs 1 OTPG:** „Eine Organspende von Personen, die das 18. Lebensjahr noch nicht vollendet
  haben, ist unzulässig.“
* **§ 8 Abs 3 OTPG:** „Die Entnahme darf nur durchgeführt werden, wenn die/der
  Lebendspenderin/Lebendspender vor der Entnahme durch eine/einen Ärztin/Arzt umfassend und in einer
  für die/den Spenderin/Spender verständlichen Weise über die geplante Entnahme, deren Zweck, die damit
  verbundenen Risken und Folgen, […] aufgeklärt wurde und die/der Spenderin/Spender ihre/seine
  Einwilligung zur Entnahme und Testung sowie zur weiteren Verwendung des Organs erteilt hat. Die
  Aufklärung hat auch auf die Notwendigkeit regelmäßiger medizinischer Nachkontrollen zum Spenderschutz
  hinzuweisen. Die Aufklärung hat sowohl schriftlich als auch mündlich zu erfolgen. Ein allfälliger
  Verzicht auf diese ärztliche Aufklärung ist rechtsunwirksam.“
* **§ 8 Abs 4 OTPG:** „Die Einwilligung muss in schriftlicher Form festgehalten werden. Die
  Einwilligung muss datiert sein und von der/vom Spenderin/Spender unterschrieben werden. Sofern
  die/der Spenderin/Spender zur Unterschriftsleistung nicht in der Lage ist, muss die Einwilligung vor
  drei Zeuginnen/Zeugen abgegeben werden, die weder am Eingriff selbst beteiligt sind noch ein
  persönliches Interesse an der Organspende haben und die Einwilligung durch ihre/seine Unterschrift
  zu bestätigen haben. Die Einwilligung kann jederzeit schriftlich oder mündlich widerrufen werden.“
* **§ 8 Abs 5 OTPG:** „Vor der Entnahme von Organen ist die/der Lebendspenderin/Lebendspender den
  erforderlichen Untersuchungen zu unterziehen, um die physischen und psychischen Risken für ihre/seine
  Gesundheit zu beurteilen. Eine Entnahme darf nicht durchgeführt werden, wenn dadurch ein ernstes
  Risiko für das Leben oder die Gesundheit der/des Spenderin/Spenders besteht. […]“
* **§ 9 OTPG:** „Die Entnahmeeinheit ist verpflichtet, Lebendspenderinnen/Lebendspendern jedenfalls
  drei Monate nach der Spende eine Nachkontrolle anzubieten. Danach müssen Entnahmeeinheiten in dem
  Stand der medizinischen Wissenschaft entsprechenden Abständen Lebendspenderinnen/Lebendspender
  schriftlich daran erinnern, dass sie sich zum Spenderinnenschutz/Spenderschutz einer fachärztlichen
  Nachkontrolle unterziehen sollen. Dafür hat die Entnahmeeinheit für jede/jeden Lebendspenderin/Lebendspender
  einen individuellen, risikobasierten Nachsorgeplan zu erstellen und diesen der/dem Spenderin/Spender
  auszuhändigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 5. Dezember 2026 mit `ris.py judikatur "Organtransplantationsgesetz"` bei `Justiz`,
`Vwgh` und `Vfgh`: jeweils 0 Treffer. Keine Rechtsprechung im RIS.

## Befunde

* **Volljährig oder nie (`minderjaehrig_nie`):** Wer das 18. Lebensjahr noch nicht vollendet hat,
  darf nicht spenden. Das Modell hat keinen Parameter für eine Zustimmung der Eltern, weil § 8 Abs 1
  keine Ausnahme kennt. Welcher Tag den 18. Geburtstag bringt, entscheiden §§ 902, 903 ABGB; der Befund
  (`spende_vor_18_geburtstag_unzulaessig`).
* **Der Verzicht auf Aufklärung zählt nicht (`verzicht_ohne_wirkung`):** Ob die Spenderin auf die
  Aufklärung verzichtet, ändert nichts, denn der Verzicht ist rechtsunwirksam (§ 8 Abs 3 Satz 4).
* **Nur die Spenderin selbst (`einwilligung_hoechstpersoenlich`):** Das Gesetz verlangt die
  Einwilligung der Spenderin selbst. Das Modell hat keinen Parameter für einen Vertreter. **Anwendung**
  (nicht Wortlaut): Eine nicht entscheidungsfähige Person (§ 24 Abs 2 ABGB) kann nicht wirksam
  einwilligen; der Erwachsenenvertreter kann daher die Einwilligung nicht ersetzen.
* **Widerruf stoppt (`widerruf_stoppt`):** Nach einem Widerruf der Einwilligung ist die Entnahme nie
  zulässig.
* **Zeugen nur bei Unterschriftsunfähigkeit (`zeugen_ersetzen_unterschrift_nur_wenn_unfaehig`):**
  Fehlt die Unterschrift, genügen die drei Zeugen nur, wenn die Spenderin zur Unterschrift nicht in
  der Lage ist.
* **Alles zusammen (`zulaessig_nur_wenn`):** `zulaessig` setzt voraus: volljährig, freiwillig und
  unentgeltlich, entscheidungsfähig, Aufklärung (Arzt, umfassend, mündlich und schriftlich),
  wirksame Einwilligung in der Form des Abs 4, Untersuchungen und kein ernstes Risiko.

**Annahmen:** Wertungen (umfassend und verständlich aufgeklärt, ernstes Risiko, persönliches Interesse
der Zeugen) sind Parameter. Das Alter ist in vollendeten Lebensjahren gegeben.

## Nicht modelliert

* Der Kreis der Empfängerinnen und Empfänger: Das OTPG nennt in den zitierten Bestimmungen keine
  Beschränkung auf Verwandte.
* Der Inhalt der Aufklärung im Einzelnen (Aufzählung in § 8 Abs 3 Satz 1 nur gekürzt zitiert), die
  Beurteilung nach dem Stand der Wissenschaft (§ 8 Abs 2), das Angebot regelmäßiger Kontrollen
  (§ 8 Abs 5 Satz 3).
* Der Zeitpunkt „jedenfalls drei Monate nach der Spende“ in § 9: Das Modell fragt nur, ob das Angebot
  gemacht wurde, nicht wann; ebenso Abstände der schriftlichen Erinnerungen.
* Verwaltungsstrafen: `OTPG/Strafbestimmungen.lean`. Lebendspende und Strafrecht (Körperverletzung),
  Haftung, Krankenanstaltenrecht (Ethikkommission, soweit sie besteht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OTPG.Lebendspende

open Grundlagen

/-- Eine geplante Lebendspende. Standardwerte: Aufklärung, Einwilligung, Form und Untersuchung
    fehlen, damit nichts „aus Versehen“ zulässig ist; freiwillig und entscheidungsfähig sind dagegen
    mit `true` vorbelegt (Regelfall), das Alter hat keinen Standardwert. -/
structure Spende where
  /-- Vollendete Lebensjahre bei der Entnahme (§ 8 Abs 1). -/
  lebensalter : Nat
  /-- § 4 Abs 1: Die Spende ist freiwillig. -/
  freiwillig : Bool := true
  /-- § 4 Abs 1 und 2: Der Spenderin oder Dritten wurde ein Gewinn oder Vorteil zugewendet oder
      versprochen (Entschädigung nach § 4 Abs 3 zählt nicht, siehe `Grundsaetze`). -/
  gewinnZugewendetOderVersprochen : Bool := false
  /-- § 24 Abs 2 ABGB: Die Spenderin ist entscheidungsfähig. Das OTPG sagt das nicht in diesem
      Wortlaut; Anschluss an die allgemeine Regel zur wirksamen Einwilligung. -/
  entscheidungsfaehig : Bool := true
  /-- § 8 Abs 3 Satz 1: Eine Ärztin oder ein Arzt hat aufgeklärt. -/
  aufklaerungDurchArzt : Bool := false
  /-- § 8 Abs 3 Satz 1 und 2: Die Aufklärung war umfassend, verständlich und wies auf die
      Nachkontrollen hin (Wertung). -/
  aufklaerungUmfassend : Bool := false
  /-- § 8 Abs 3 Satz 3: Die Aufklärung erfolgte mündlich. -/
  aufklaerungMuendlich : Bool := false
  /-- § 8 Abs 3 Satz 3: Die Aufklärung erfolgte schriftlich. -/
  aufklaerungSchriftlich : Bool := false
  /-- § 8 Abs 3 Satz 4: Die Spenderin hat auf die Aufklärung verzichtet. Ohne Wirkung. -/
  aufklaerungVerzichtet : Bool := false
  /-- § 8 Abs 3 Satz 1: Die Spenderin hat in Entnahme, Testung und weitere Verwendung eingewilligt. -/
  eingewilligt : Bool := false
  /-- § 8 Abs 4 Satz 1: Die Einwilligung ist schriftlich festgehalten. -/
  einwilligungSchriftlich : Bool := false
  /-- § 8 Abs 4 Satz 2: Die Einwilligung ist datiert. -/
  einwilligungDatiert : Bool := false
  /-- § 8 Abs 4 Satz 2: Die Spenderin hat die Einwilligung unterschrieben. -/
  unterschrieben : Bool := false
  /-- § 8 Abs 4 Satz 3: Die Spenderin ist zur Unterschrift nicht in der Lage. -/
  unterschriftsunfaehig : Bool := false
  /-- § 8 Abs 4 Satz 3: Die Einwilligung wurde vor drei Zeugen abgegeben, die weder am Eingriff
      beteiligt sind noch ein persönliches Interesse haben und unterschrieben haben. -/
  dreiZeugenUnabhaengig : Bool := false
  /-- § 8 Abs 4 Satz 4: Die Einwilligung wurde widerrufen (schriftlich oder mündlich). -/
  widerrufen : Bool := false
  /-- § 8 Abs 5 Satz 1: Die erforderlichen Untersuchungen wurden durchgeführt. -/
  untersucht : Bool := false
  /-- § 8 Abs 5 Satz 2: Die Entnahme brächte ein ernstes Risiko für Leben oder Gesundheit
      (Wertung). -/
  ernstesRisiko : Bool := false
  deriving DecidableEq, Repr

/-- § 8 Abs 3 Satz 1 bis 4: Die Aufklärung genügt, wenn eine Ärztin oder ein Arzt umfassend, mündlich
    und schriftlich aufgeklärt hat. Ein Verzicht ändert nichts. -/
def Spende.aufklaerungOk (s : Spende) : Bool :=
  s.aufklaerungDurchArzt && s.aufklaerungUmfassend && s.aufklaerungMuendlich &&
    s.aufklaerungSchriftlich

/-- § 8 Abs 4 Satz 1 bis 3: Form der Einwilligung: schriftlich, datiert und entweder von der
    Spenderin unterschrieben oder, wenn sie dazu nicht in der Lage ist, vor drei unabhängigen
    Zeugen abgegeben. -/
def Spende.formOk (s : Spende) : Bool :=
  s.einwilligungSchriftlich && s.einwilligungDatiert &&
    (s.unterschrieben || (s.unterschriftsunfaehig && s.dreiZeugenUnabhaengig))

/-- Ergebnis der Prüfung einer Lebendspende. -/
inductive Ergebnis where
  /-- Keine der modellierten Hürden besteht (nicht: die Spende ist medizinisch vertretbar). -/
  | zulaessig
  /-- § 8 Abs 1: Das 18. Lebensjahr ist nicht vollendet. -/
  | unzulaessigMinderjaehrig
  /-- § 4 Abs 1 und 2: Nicht freiwillig oder Gewinn oder Vorteil. -/
  | unzulaessigNichtFreiwilligOderEntgeltlich
  /-- Anschluss an § 24 Abs 2 ABGB: Die Spenderin ist nicht entscheidungsfähig. -/
  | unzulaessigNichtEntscheidungsfaehig
  /-- § 8 Abs 3: Die Aufklärung fehlt oder genügt nicht. -/
  | unzulaessigAufklaerung
  /-- § 8 Abs 3 und 4 Satz 4: Es fehlt die Einwilligung oder sie ist widerrufen. -/
  | unzulaessigKeineEinwilligung
  /-- § 8 Abs 4 Satz 1 bis 3: Die Einwilligung hat die Form nicht gewahrt. -/
  | unzulaessigEinwilligungsform
  /-- § 8 Abs 5 Satz 1: Die erforderlichen Untersuchungen fehlen. -/
  | unzulaessigNichtUntersucht
  /-- § 8 Abs 5 Satz 2: Ernstes Risiko für Leben oder Gesundheit. -/
  | unzulaessigErnstesRisiko
  deriving DecidableEq, Repr

/-- Prüfung der Lebendspende nach §§ 4 und 8. Die Reihenfolge ist eine Wahl des Modells; für
    `zulaessig` kommt es darauf nicht an (`zulaessig_nur_wenn`). -/
def Spende.ergebnis (s : Spende) : Ergebnis :=
  if s.lebensalter < 18 then .unzulaessigMinderjaehrig
  else if !s.freiwillig || s.gewinnZugewendetOderVersprochen then
    .unzulaessigNichtFreiwilligOderEntgeltlich
  else if !s.entscheidungsfaehig then .unzulaessigNichtEntscheidungsfaehig
  else if !s.aufklaerungOk then .unzulaessigAufklaerung
  else if !s.eingewilligt || s.widerrufen then .unzulaessigKeineEinwilligung
  else if !s.formOk then .unzulaessigEinwilligungsform
  else if !s.untersucht then .unzulaessigNichtUntersucht
  else if s.ernstesRisiko then .unzulaessigErnstesRisiko
  else .zulaessig

/-- Befund (§ 8 Abs 1, mit § 21 Abs 2 ABGB): Wer minderjährig ist, darf nicht spenden, was sonst
    erfüllt ist. -/
theorem minderjaehrig_nie (s : Spende)
    (h : ABGB.Geschaeftsfaehigkeit.minderjaehrig s.lebensalter = true) :
    s.ergebnis = .unzulaessigMinderjaehrig := by
  have h' : s.lebensalter < 18 := of_decide_eq_true h
  simp [Spende.ergebnis, h']

/-- Befund (§ 8 Abs 1, §§ 902, 903 ABGB): Rechnet man das Alter aus Geburtsdatum und Stichtag
    (`Datum.lebensalter`), so ist die Spende vor dem 18. Geburtstag unzulässig. Die Gegenrichtung (ab dem Geburtstag
    nicht mehr aus Altersgründen unzulässig) steht in `ergebnis`, nicht in diesem Satz. -/
theorem spende_vor_18_geburtstag_unzulaessig (geb stichtag : Datum) (s : Spende)
    (h : Datum.lebensalter geb stichtag < 18) :
    { s with lebensalter := Datum.lebensalter geb stichtag }.ergebnis = .unzulaessigMinderjaehrig := by
  simp [Spende.ergebnis, h]

/-- Befund (§ 8 Abs 3 Satz 4): Ein Verzicht auf die Aufklärung ändert am Ergebnis nichts. -/
theorem verzicht_ohne_wirkung (s : Spende) (b : Bool) :
    { s with aufklaerungVerzichtet := b }.ergebnis = s.ergebnis := by
  simp [Spende.ergebnis, Spende.aufklaerungOk, Spende.formOk]

/-- Befund (§ 8 Abs 4 Satz 4): Nach dem Widerruf ist die Entnahme nie zulässig. -/
theorem widerruf_stoppt (s : Spende) (h : s.widerrufen = true) : s.ergebnis ≠ .zulaessig := by
  intro hz
  unfold Spende.ergebnis at hz
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  rename_i h5
  simp_all

/-- Befund (§ 8 Abs 4 Satz 3): Ohne Unterschrift und ohne Unterschriftsunfähigkeit hilft auch die
    Anwesenheit dreier Zeugen nicht. -/
theorem zeugen_ersetzen_unterschrift_nur_wenn_unfaehig (s : Spende)
    (h1 : s.unterschrieben = false) (h2 : s.unterschriftsunfaehig = false) :
    s.formOk = false := by
  simp [Spende.formOk, h1, h2]

/-- Befund: Es gibt keine Vertreter im Modell; die Einwilligung steht nur in der Hand der
    entscheidungsfähigen Spenderin. Ist sie nicht entscheidungsfähig (und volljährig, freiwillig,
    unentgeltlich), ist die Entnahme unzulässig, was sonst erfüllt ist. -/
theorem einwilligung_hoechstpersoenlich (s : Spende) (h18 : 18 ≤ s.lebensalter)
    (hf : s.freiwillig = true) (hg : s.gewinnZugewendetOderVersprochen = false)
    (he : s.entscheidungsfaehig = false) :
    s.ergebnis = .unzulaessigNichtEntscheidungsfaehig := by
  have : ¬ s.lebensalter < 18 := by omega
  simp [Spende.ergebnis, this, hf, hg, he]

/-- Befund: `zulaessig` setzt alle Voraussetzungen zugleich voraus. -/
theorem zulaessig_nur_wenn (s : Spende) (h : s.ergebnis = .zulaessig) :
    18 ≤ s.lebensalter ∧ s.freiwillig = true ∧ s.gewinnZugewendetOderVersprochen = false ∧
    s.entscheidungsfaehig = true ∧ s.aufklaerungOk = true ∧ s.eingewilligt = true ∧
    s.widerrufen = false ∧ s.formOk = true ∧ s.untersucht = true ∧ s.ernstesRisiko = false := by
  unfold Spende.ergebnis at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  simp_all

/-- Nachsorge nach § 9. -/
structure Nachsorge where
  /-- § 9 Satz 1: Eine Nachkontrolle wurde (jedenfalls nach drei Monaten) angeboten. -/
  nachkontrolleAngeboten : Bool
  /-- § 9 Satz 2: Die Spenderin wird in den gebotenen Abständen schriftlich erinnert. -/
  schriftlichErinnert : Bool
  /-- § 9 Satz 3: Ein individueller, risikobasierter Nachsorgeplan wurde erstellt und der
      Spenderin ausgehändigt. -/
  nachsorgeplanAusgehaendigt : Bool
  deriving DecidableEq, Repr

/-- § 9: Die Entnahmeeinheit hat ihre Pflichten erfüllt, wenn alle drei Teile erfüllt sind. -/
def Nachsorge.erfuellt (n : Nachsorge) : Bool :=
  n.nachkontrolleAngeboten && n.schriftlichErinnert && n.nachsorgeplanAusgehaendigt

/-- Ein vollständiger Fall: volljährig, freiwillig, aufgeklärt, schriftlich und unterschrieben
    eingewilligt, untersucht. -/
def vollstaendig : Spende :=
  { lebensalter := 40, aufklaerungDurchArzt := true, aufklaerungUmfassend := true,
    aufklaerungMuendlich := true, aufklaerungSchriftlich := true, eingewilligt := true,
    einwilligungSchriftlich := true, einwilligungDatiert := true, unterschrieben := true,
    untersucht := true }

/-- Die Spenderin kann nicht unterschreiben; drei unabhängige Zeugen bestätigen (§ 8 Abs 4
    Satz 3). -/
def mitZeugen : Spende :=
  { vollstaendig with unterschrieben := false, unterschriftsunfaehig := true,
                      dreiZeugenUnabhaengig := true }

/-- Geboren am 6. Dezember 2008. -/
def geburt : Datum := ⟨2008, 12, 6⟩

/-- Nicht-Leerheit: Jeder Ausgang kommt vor, auch die Einwilligung mit drei Zeugen bei
    Unterschriftsunfähigkeit, und der 18. Geburtstag am 6. Dezember 2026. -/
example :
    vollstaendig.ergebnis = .zulaessig ∧
    { vollstaendig with lebensalter := 17 }.ergebnis = .unzulaessigMinderjaehrig ∧
    { vollstaendig with gewinnZugewendetOderVersprochen := true }.ergebnis
      = .unzulaessigNichtFreiwilligOderEntgeltlich ∧
    { vollstaendig with entscheidungsfaehig := false }.ergebnis
      = .unzulaessigNichtEntscheidungsfaehig ∧
    { vollstaendig with aufklaerungSchriftlich := false }.ergebnis = .unzulaessigAufklaerung ∧
    { vollstaendig with aufklaerungSchriftlich := false, aufklaerungVerzichtet := true }.ergebnis
      = .unzulaessigAufklaerung ∧
    { vollstaendig with eingewilligt := false }.ergebnis = .unzulaessigKeineEinwilligung ∧
    { vollstaendig with widerrufen := true }.ergebnis = .unzulaessigKeineEinwilligung ∧
    { vollstaendig with einwilligungDatiert := false }.ergebnis = .unzulaessigEinwilligungsform ∧
    mitZeugen.ergebnis = .zulaessig ∧
    { vollstaendig with untersucht := false }.ergebnis = .unzulaessigNichtUntersucht ∧
    { vollstaendig with ernstesRisiko := true }.ergebnis = .unzulaessigErnstesRisiko ∧
    { vollstaendig with lebensalter := Datum.lebensalter geburt ⟨2026, 12, 5⟩ }.ergebnis
      = .unzulaessigMinderjaehrig ∧
    { vollstaendig with lebensalter := Datum.lebensalter geburt ⟨2026, 12, 6⟩ }.ergebnis
      = .zulaessig := by
  decide

/-- Nachsorge: vollständig und unvollständig. -/
example :
    ({ nachkontrolleAngeboten := true, schriftlichErinnert := true,
       nachsorgeplanAusgehaendigt := true } : Nachsorge).erfuellt = true ∧
    ({ nachkontrolleAngeboten := true, schriftlichErinnert := true,
       nachsorgeplanAusgehaendigt := false } : Nachsorge).erfuellt = false := by
  decide

end AustrianLawLean.OTPG.Lebendspende
