import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.SPG.Erkennungsdienst
import AustrianLawLean.SPG.ErkennungsdienstDaten

/-!
# Wann löscht die Polizei meine Fingerabdrücke, Fotos und DNA? (§§ 73, 74 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 73 (`NOR40202144`) in Kraft ab 25. Mai 2018, § 74 (`NOR40149277`) ab 10. April 2013.

* **Kein Verdacht mehr:** Dann muss die Polizei von sich aus löschen, außer konkrete Umstände lassen weitere gefährliche Angriffe befürchten.
* **Nach einer Verurteilung:** Feste Fristen gibt es erst mit 80 oder fünf Jahre nach dem Tod. Vorher zählt, ob die Speicherung noch verhältnismäßig ist.
* **Fingerabdrücke und Fotos von Kindern:** War jemand bei der Abnahme noch strafunmündig, also unter 14, sind sie nach drei Jahren zu löschen, wenn keine weitere Behandlung dazukommt. Ob das auch für DNA gilt, ist offen.
* **Selbst beantragen:** Wer meint, dass seine Daten zu Unrecht gespeichert sind, kann die Löschung nach dem Datenschutzgesetz verlangen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 73 und 74 SPG.

* **VfGH G76/12** (Dokumentnummer `JFR_20130312_13G00076_01`): § 73 Abs 1 zählt nur häufige Fälle auf. Daneben verlangt der VfGH »im Einzelfall eine angemessene Abwägung und Gewichtung« der Interessen. Die Absätze 1 und 2 des § 74 hob er auf, weil sie nach einer Verurteilung keine Löschung zuließen.
* **VwGH Ra 2020/04/0083** (Dokumentnummer `JWR_2020040083_20230627L04`): Die Löschung nach § 73 Abs 1 Z 4 verlangt »eine fallbezogene Beurteilung und Entscheidung durch die Behörden«.
* **VwGH Ro 2022/04/0002** (Dokumentnummer `JWR_2022040002_20250320J02`): Wurde das Verfahren wegen fehlender Schuld eingestellt, sagt das nichts darüber, »ob ein die weitere Datenspeicherung rechtfertigender Tatverdacht vorliegt«.
* **VwGH 2000/01/0233** (Dokumentnummer `JWR_2000010233_20011002X01`), zur alten Rechtslage: Es ist ein Unterschied, ob der Verdacht widerlegt oder nur nicht bewiesen ist. Das Gericht unterscheidet zwischen »einer evidenten Entkräftung der Verdachtslage einerseits und zwischen einer bloßen "Nicht-Erweisbarkeit" andererseits«.
* **VwGH 2007/21/0508** (Dokumentnummer `JWR_2007210508_20080228X01`): Aus der Anzeige allein »oder aus einer Verdachtslage« darf die Behörde keine Schlüsse auf künftige Straftaten ziehen. Sie muss die Tat näher darstellen.

Unionsrecht: Art 5 und 10 der Richtlinie (EU) 2016/680, dazu der EuGH (CELLAR, abgefragt am 27. Dezember 2026):

* **EuGH (Große Kammer) 30. 1. 2024, C-118/22 (Direktor na Glavna direktsia „Natsionalna politsia“), ECLI:EU:C:2024:97:** Biometrische und genetische Daten Verurteilter dürfen nicht allgemein bis zum Tod gespeichert bleiben, wenn niemand regelmäßig prüfen muss, ob das noch nötig ist, und der Betroffene keine Löschung verlangen kann.
* **EuGH 20. 11. 2025, C-57/23 (Policejní prezidium), ECLI:EU:C:2025:905:** Eine Höchstdauer muss das Gesetz nicht nennen. Es braucht aber angemessene Fristen für eine regelmäßige Prüfung, ob die weitere Speicherung unbedingt erforderlich ist.

## Befunde

* **Einstellung des Verfahrens löscht nicht von selbst** (`spg_ed_loeschen_verdacht`): Entscheidend ist, ob noch ein Verdacht besteht, nicht wie das Verfahren endete.
* **Verurteilte** (`spg_ed_loeschen_verurteilt`): Bei ihnen gilt der Verdacht als fortbestehend. Deshalb greift die Löschung wegen weggefallenen Verdachts nicht.
* **Abwägung im Einzelfall** (`spg_ed_loeschen_abwaegung`): Auch Verurteilte können Löschung verlangen, wenn die Speicherung nicht mehr verhältnismäßig ist.
* **Kein Speichern bis zum Tod ohne Prüfung:** § 73 selbst verlangt nach einer Verurteilung keine regelmäßige Prüfung. Sie folgt aus § 63 Abs 2 SPG: Bleiben automatisiert verarbeitete Daten sechs Jahre unverändert, muss die Behörde prüfen, ob sie noch gebraucht werden (`SPG/Richtigstellung`). Löschung kann man nach § 45 DSG verlangen (`NOR40201411`). Ob sechs Jahre im Sinn des EuGH angemessen sind, ist nicht entschieden.
* **Nur bei weggefallenem Verdacht wird man verständigt** (`spg_ed_verstaendigung`).

## Auslegung

* **Fristen:** Das Modell löscht an dem Tag, an dem die Jahre voll sind.
* **Kinder** (§ 73 Abs 1 Z 2): Es zählt das Alter bei der Behandlung, nicht bei der Tat. Strafmündig ist man erst nach Ablauf des 14. Geburtstags (OGH RS0103987, `Grundlagen/Lebensalter`).
* **DNA von Kindern:** Z 2 nennt nur Behandlungen nach § 65 Abs 1. Für DNA nach § 67 könnte man ihn entsprechend anwenden; das Modell antwortet `offen`.
* **Antrag nach dem Datenschutzgesetz:** § 74 regelt nur Daten, die man freiwillig abgegeben hat. Die Absätze für Verdächtige hat der VfGH 2013 aufgehoben. Für sie gilt § 45 DSG; dieses Modul rechnet ihn nicht.
* **Vermisste, die tot gefunden wurden** (§ 73 Abs 4): fünf Jahre ab der Feststellung des Todes.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Beide Bestimmungen zusammen gelten so seit 25. Mai 2018; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p73/abs1/satz1: Einleitung; die Fälle stehen in den Ziffern.
* @nicht-modelliert p73/abs2: Der Innenminister kann mit Verordnung eine frühere Löschung vorsehen.
* @nicht-modelliert p73/abs3/satz2: Verständigung in den Fällen dieser Verordnung.
* @nicht-modelliert p74/t1/satz1: Anmerkung des RIS zu aufgehobenen Absätzen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73, 74 SPG; VfGH G76/12; VwGH Ra 2020/04/0083, Ro 2022/04/0002, 2007/21/0508 | `spg_ed_loeschen_verdacht`, `spg_ed_loeschen_verurteilt`, `spg_ed_loeschen_abwaegung`, `spg_ed_loeschen_alter`, `spg_ed_loeschen_kind`, `spg_ed_loeschen_spuren`, `spg_ed_loeschen_vermisst_tot`, `spg_ed_verstaendigung`, `spg_ed_loeschen_antrag`, `spg_ed_loeschart`

namespace AustrianLawLean.SPG.ErkennungsdienstLoeschung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Erkennungsdienst (Verdachtslage)
open ErkennungsdienstDaten (Herkunft)

/-- Was mit einem Vermissten geschah. -/
inductive Ausgang where
  | nochVermisst
  | lebendGefunden
  | totGefunden (festgestellt : Datum)
  deriving DecidableEq, Repr

/-- Gespeicherte Fingerabdrücke, Fotos oder DNA. -/
structure Daten where
  herkunft : Herkunft
  /-- Es ist DNA, nicht Fingerabdruck oder Foto. -/
  dna : Bool
  geboren : Datum
  /-- Tag der letzten erkennungsdienstlichen Behandlung oder Ermittlung. -/
  zuletzt : Datum
  gestorben : Option Datum
  verdachtslage : Verdachtslage
  /-- Konkrete Umstände lassen befürchten, dass er gefährliche Angriffe begehen wird. -/
  konkreteGefahr : Wertung
  /-- VfGH G76/12: Das Interesse an der Speicherung überwiegt in diesem Fall noch das Interesse des Betroffenen an der Löschung. -/
  speichernVerhaeltnismaessig : Wertung
  /-- Die Daten haben ihren Zweck für den Anlassfall erfüllt. -/
  funktionErfuellt : Wertung
  /-- Für Mitarbeiter in der Spurenausscheidungsevidenz: Übt er diese Arbeit noch regelmäßig aus? `none`: nicht dort gespeichert. -/
  nochImDienst : Option Bool
  ausgang : Ausgang
  deriving DecidableEq, Repr

/-- § 73 Abs 1 Z 1 und 3: Löschen wegen hohen Alters oder Todes?
    * @key p73/abs1/z1
    * @key p73/abs1/z3 -/
def Daten.alterOderTod (d : Daten) (tag : Datum) : Bool :=
  (vollendetAmAnfang d.geboren tag 80 && le (plusJahre d.zuletzt 5) tag) || (match d.gestorben with | some t => le (plusJahre t 5) tag | none => false)

/-- § 73 Abs 1 Z 2: Muss sie die Daten löschen, weil der Verdächtige bei der letzten Behandlung strafunmündig war und seither drei Jahre vergangen sind? Für DNA ist das offen.
    * @key p73/abs1/z2 -/
def Daten.vomKind (d : Daten) (tag : Datum) : Wertung :=
  und (ofBool (!vollendetNachAblauf d.geboren d.zuletzt 14 && le (plusJahre d.zuletzt 3) tag)) (if d.dna then offen else ja)

/-- § 73 Abs 1, VfGH G76/12: Muss sie die Daten nach §§ 65 und 67 unabhängig vom einzelnen Anlass löschen, wegen Alters, Todes oder weil die Speicherung im Einzelfall nicht mehr verhältnismäßig ist? -/
def Daten.allgemeinerGrund (d : Daten) (tag : Datum) : Wertung := oder (ofBool (d.alterOderTod tag)) (nicht d.speichernVerhaeltnismaessig)

/-- § 73 Abs 1 und 4 bis 6: Muss die Polizei die Daten an diesem Tag von sich aus löschen?
    * @key p73/abs1/z4
    * @key p73/abs1/z5
    * @key p73/abs1/z6
    * @key p73/abs4
    * @key p73/abs5
    * @key p73/abs6 -/
def Daten.vonAmtsWegenLoeschen (d : Daten) (tag : Datum) : Wertung := match d.herkunft with
  | .verdacht =>
    oder (oder (d.allgemeinerGrund tag) (d.vomKind tag)) (und (nicht d.verdachtslage.besteht) (nicht d.konkreteGefahr))
  | .spurenAussortieren => oder (d.allgemeinerGrund tag) (match d.nochImDienst with | some imDienst => ofBool (!imDienst) | none => d.funktionErfuellt)
  | .identitaet _ => oder (d.allgemeinerGrund tag) d.funktionErfuellt
  | .vermisst => match d.ausgang with
    | .nochVermisst => nein
    | .lebendGefunden => ja
    | .totGefunden festgestellt => ofBool (le (plusJahre festgestellt 5) tag)
  | .leicheIdentitaet | .leicheSpuren => oder (ofBool (le (plusJahre d.zuletzt 5) tag)) d.funktionErfuellt
  | .antrag _ | .vorsorge => ofBool (match d.gestorben with | some t => le t tag | none => false)

/-- § 73 Abs 3 Satz 1: Muss die Polizei den Betroffenen von der Löschung verständigen? `keinVerdachtMehr`: gelöscht nach Abs 1 Z 4. Für andere Löschungen sagt der Satz nichts.
    * @key p73/abs3/satz1 -/
def verstaendigen (keinVerdachtMehr adresseBekanntOderLeichtFeststellbar : Bool) : Wertung := if keinVerdachtMehr then ofBool adresseBekanntOderLeichtFeststellbar else offen

inductive Loeschweg where
  /-- § 74: Die Polizei muss auf Antrag löschen. -/
  | aufAntrag
  /-- Nur nach § 45 DSG, wenn die Daten zu Unrecht verarbeitet werden. -/
  | datenschutzgesetz
  deriving DecidableEq, Repr

/-- § 74 Abs 3: Welchen Weg gibt es, die Löschung selbst zu verlangen? Eigene Fotos kann man sich ausfolgen lassen.
    * @key p74/abs3 -/
def loeschweg : Herkunft → Loeschweg
  | .antrag _ | .vorsorge => .aufAntrag
  | _ => .datenschutzgesetz

inductive Loeschart where
  /-- Der Zugriff ist gesperrt, die Daten sind noch da. -/
  | logisch
  | physisch
  deriving DecidableEq, Repr

/-- § 73 Abs 7: Wie wird gelöscht? `nurZuTerminen`: Endgültig löschen geht aus wirtschaftlichen Gründen nur zu bestimmten Zeitpunkten.
    * @key p73/abs7 -/
def loeschschritte (nurZuTerminen : Bool) : List Loeschart := if nurZuTerminen then [.logisch, .physisch] else [.physisch]

/-! ## Sätze -/

/-- Fingerabdrücke eines Verdächtigen, geboren 1. 5. 1990, abgenommen am 1. 3. 2026. -/
def beispielDaten : Daten := ⟨.verdacht, false, ⟨1990, 5, 1⟩, ⟨2026, 3, 1⟩, none, ⟨ja, false, ja⟩, nein, ja, nein, none, .nochVermisst⟩

/-- Befund: Besteht kein Verdacht mehr, ist zu löschen, außer es besteht konkrete Gefahr. Bleibt der Verdacht offen, ist auch das Ergebnis offen. -/
theorem spg_ed_loeschen_verdacht :
    beispielDaten.vonAmtsWegenLoeschen ⟨2027, 1, 1⟩ = nein ∧ { beispielDaten with verdachtslage := ⟨nein, false, ja⟩ }.vonAmtsWegenLoeschen ⟨2027, 1, 1⟩ = ja ∧
    { beispielDaten with verdachtslage := ⟨nein, false, ja⟩, konkreteGefahr := ja }.vonAmtsWegenLoeschen ⟨2027, 1, 1⟩ = nein ∧ { beispielDaten with verdachtslage := ⟨offen, false, ja⟩ }.vonAmtsWegenLoeschen ⟨2027, 1, 1⟩ = offen := by
  decide +kernel

/-- Befund: Nach einer Verurteilung bleibt es beim Verdacht. Bleibt die Speicherung verhältnismäßig, sind die Daten erst mit 80 oder fünf Jahre nach dem Tod zu löschen. -/
theorem spg_ed_loeschen_verurteilt :
    { beispielDaten with verdachtslage := ⟨nein, true, ja⟩ }.vonAmtsWegenLoeschen ⟨2050, 1, 1⟩ = nein ∧ { beispielDaten with verdachtslage := ⟨nein, true, ja⟩ }.vonAmtsWegenLoeschen ⟨2070, 5, 1⟩ = ja := by
  decide +kernel

/-- Befund: Auch nach einer Verurteilung ist zu löschen, wenn die Speicherung im Einzelfall nicht mehr verhältnismäßig ist. Ob das so ist, bleibt eine Wertung. -/
theorem spg_ed_loeschen_abwaegung :
    { beispielDaten with verdachtslage := ⟨nein, true, ja⟩, speichernVerhaeltnismaessig := nein }.vonAmtsWegenLoeschen ⟨2050, 1, 1⟩ = ja ∧ { beispielDaten with speichernVerhaeltnismaessig := offen }.vonAmtsWegenLoeschen ⟨2050, 1, 1⟩ = offen ∧
    { beispielDaten with herkunft := .identitaet false, speichernVerhaeltnismaessig := nein }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = ja ∧ { beispielDaten with herkunft := .spurenAussortieren, speichernVerhaeltnismaessig := nein }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = ja := by
  decide +kernel

/-- Mit 80, aber frühestens fünf Jahre nach der letzten Abnahme. Oder fünf Jahre nach dem Tod. -/
theorem spg_ed_loeschen_alter :
    beispielDaten.vonAmtsWegenLoeschen ⟨2070, 4, 30⟩ = nein ∧ beispielDaten.vonAmtsWegenLoeschen ⟨2070, 5, 1⟩ = ja ∧
    { beispielDaten with zuletzt := ⟨2068, 3, 1⟩ }.vonAmtsWegenLoeschen ⟨2073, 2, 28⟩ = nein ∧ { beispielDaten with zuletzt := ⟨2068, 3, 1⟩ }.vonAmtsWegenLoeschen ⟨2073, 3, 1⟩ = ja ∧
    { beispielDaten with gestorben := some ⟨2030, 6, 1⟩ }.vonAmtsWegenLoeschen ⟨2035, 5, 31⟩ = nein ∧ { beispielDaten with gestorben := some ⟨2030, 6, 1⟩ }.vonAmtsWegenLoeschen ⟨2035, 6, 1⟩ = ja := by
  decide +kernel

/-- Befund: War der Verdächtige bei der Abnahme noch nicht 14, ist nach drei Jahren ohne neue Behandlung zu löschen. Der 14. Geburtstag selbst zählt noch dazu, der Tag danach nicht. Für DNA ist es offen. -/
theorem spg_ed_loeschen_kind :
    { beispielDaten with geboren := ⟨2013, 5, 1⟩ }.vonAmtsWegenLoeschen ⟨2029, 2, 28⟩ = nein ∧ { beispielDaten with geboren := ⟨2013, 5, 1⟩ }.vonAmtsWegenLoeschen ⟨2029, 3, 1⟩ = ja ∧
    { beispielDaten with geboren := ⟨2012, 3, 1⟩ }.vonAmtsWegenLoeschen ⟨2029, 3, 1⟩ = ja ∧ { beispielDaten with geboren := ⟨2012, 2, 29⟩ }.vonAmtsWegenLoeschen ⟨2029, 3, 1⟩ = nein ∧
    { beispielDaten with geboren := ⟨2012, 2, 28⟩ }.vonAmtsWegenLoeschen ⟨2029, 3, 1⟩ = nein ∧
    { beispielDaten with geboren := ⟨2013, 5, 1⟩, dna := true }.vonAmtsWegenLoeschen ⟨2029, 2, 28⟩ = nein ∧ { beispielDaten with geboren := ⟨2013, 5, 1⟩, dna := true }.vonAmtsWegenLoeschen ⟨2029, 3, 1⟩ = offen := by
  decide +kernel

/-- Daten Unverdächtiger sind zu löschen, sobald sie nicht mehr gebraucht werden, die von Mitarbeitern, sobald sie die Arbeit nicht mehr regelmäßig ausüben. -/
theorem spg_ed_loeschen_spuren :
    { beispielDaten with herkunft := .spurenAussortieren }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = nein ∧ { beispielDaten with herkunft := .spurenAussortieren, funktionErfuellt := ja }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = ja ∧
    { beispielDaten with herkunft := .spurenAussortieren, funktionErfuellt := ja, nochImDienst := some true }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = nein ∧
    { beispielDaten with herkunft := .spurenAussortieren, nochImDienst := some false }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = ja ∧ { beispielDaten with herkunft := .spurenAussortieren }.vonAmtsWegenLoeschen ⟨2070, 5, 1⟩ = ja ∧
    { beispielDaten with herkunft := .identitaet true }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = nein ∧ { beispielDaten with herkunft := .identitaet false, funktionErfuellt := ja }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = ja ∧
    { beispielDaten with herkunft := .identitaet true }.vonAmtsWegenLoeschen ⟨2070, 5, 1⟩ = ja := by
  decide +kernel

/-- Vermisste: löschen, wenn sie gefunden sind; wurden sie tot gefunden, nach fünf Jahren. Leichen: spätestens nach fünf Jahren. -/
theorem spg_ed_loeschen_vermisst_tot :
    { beispielDaten with herkunft := .vermisst }.vonAmtsWegenLoeschen ⟨2040, 1, 1⟩ = nein ∧ { beispielDaten with herkunft := .vermisst, ausgang := .lebendGefunden }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = ja ∧
    { beispielDaten with herkunft := .vermisst, ausgang := .totGefunden ⟨2026, 4, 1⟩ }.vonAmtsWegenLoeschen ⟨2031, 3, 31⟩ = nein ∧
    { beispielDaten with herkunft := .vermisst, ausgang := .totGefunden ⟨2026, 4, 1⟩ }.vonAmtsWegenLoeschen ⟨2031, 4, 1⟩ = ja ∧
    { beispielDaten with herkunft := .leicheIdentitaet }.vonAmtsWegenLoeschen ⟨2031, 2, 28⟩ = nein ∧ { beispielDaten with herkunft := .leicheSpuren }.vonAmtsWegenLoeschen ⟨2031, 3, 1⟩ = ja ∧
    { beispielDaten with herkunft := .leicheSpuren, funktionErfuellt := ja }.vonAmtsWegenLoeschen ⟨2026, 4, 1⟩ = ja := by
  decide +kernel

/-- Befund: Verständigt wird, wenn der Verdacht weggefallen und die Adresse bekannt ist. Für andere Löschungen nennt das Gesetz keine Verständigung. -/
theorem spg_ed_verstaendigung : verstaendigen true true = ja ∧ verstaendigen true false = nein ∧ verstaendigen false true = offen := by
  decide

/-- Freiwillig Abgegebenes löscht die Polizei auf Antrag oder nach dem Tod. Für alles andere gibt es das Datenschutzgesetz. -/
theorem spg_ed_loeschen_antrag :
    loeschweg (.antrag true) = .aufAntrag ∧ loeschweg .vorsorge = .aufAntrag ∧ loeschweg .verdacht = .datenschutzgesetz ∧ loeschweg (.identitaet true) = .datenschutzgesetz ∧
    { beispielDaten with herkunft := .antrag true }.vonAmtsWegenLoeschen ⟨2070, 5, 1⟩ = nein ∧ { beispielDaten with herkunft := .vorsorge, gestorben := some ⟨2030, 6, 1⟩ }.vonAmtsWegenLoeschen ⟨2030, 6, 1⟩ = ja ∧
    { beispielDaten with herkunft := .vorsorge, gestorben := some ⟨2030, 6, 1⟩ }.vonAmtsWegenLoeschen ⟨2030, 5, 31⟩ = nein := by
  decide +kernel

/-- Geht das endgültige Löschen nur zu bestimmten Terminen, ist der Zugriff bis dahin zu sperren. -/
theorem spg_ed_loeschart : loeschschritte true = [.logisch, .physisch] ∧ loeschschritte false = [.physisch] := by
  decide

end AustrianLawLean.SPG.ErkennungsdienstLoeschung
