import AustrianLawLean.ASVG.Gesamtvertrag341
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Kassenvertrag eines Arztes: Aufnahme, Erlöschen, Kündigung (§§ 342c, 343 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (mit `--datum 2027-07-01` für §§ 342, 343 derselbe Text), CC BY 4.0,
ASVG (Gesetzesnummer `10008147`): § 342c (`NOR40259073`), § 343 (`NOR40264361`), § 709 (`NOR40196137`). Vorfassungen wurden nicht gelesen.
* **§ 709 Abs 2 Satz 1 ASVG:** „Die im § 342c Abs. 12 genannte Frist von drei Jahren verlängert sich auf fünf Jahre, wenn die
  Invertragnahme spätestens zum 31. Dezember 2025 erfolgt ist.“

Zitate:
* **§ 343 Abs 1 Satz 3 ASVG:** „Mit approbierten Ärztinnen/Ärzten (§ 44 Abs. 1 ÄrzteG 1998) kann kein Einzelvertrag
  abgeschlossen werden, es sei denn, der Arzt/die Ärztin hat gemäß Artikel 29 der Richtlinie 2005/36/EG über die Anerkennung
  von Berufsqualifikationen das Recht erworben, den ärztlichen Beruf als Arzt/Ärztin für Allgemeinmedizin im Rahmen eines
  Sozialversicherungssystems auszuüben.“
* **§ 343 Abs 2 ASVG** (Auszug): „Das Vertragsverhältnis zwischen dem Vertragsarzt oder der Vertrags-Gruppenpraxis und dem
  Träger der Krankenversicherung erlischt ohne Kündigung im Falle: […] 4. der rechtskräftigen Verurteilung des Vertragsarztes
  oder eines Gesellschafters der Vertrags-Gruppenpraxis a) wegen einer oder mehrerer mit Vorsatz begangener gerichtlich
  strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe oder b) wegen einer mit Bereicherungsvorsatz
  begangenen gerichtlich strafbaren Handlung. […] 7. des Erreichens der jeweils festgelegten Altersgrenze mit Ablauf des
  jeweiligen Kalendervierteljahres;“
* **§ 343 Abs 4 Satz 1 und 2 ASVG:** „Das Vertragsverhältnis kann unbeschadet der Bestimmungen der Abs. 2 und 3 von beiden
  Teilen unter Einhaltung einer dreimonatigen Kündigungsfrist zum Ende eines Kalendervierteljahres gekündigt werden. Der
  Krankenversicherungsträger kann nur wegen wiederholter nicht unerheblicher oder wegen schwerwiegender Vertrags- oder
  Berufspflichtverletzungen unter Angabe der Gründe schriftlich kündigen.“
* **§ 343 Abs 4 Satz 3 bis 5 ASVG:** „Der gekündigte Arzt/die gekündigte Ärztin oder die gekündigte Vertrags-Gruppenpraxis
  kann innerhalb von zwei Wochen die Kündigung bei der Landesschiedskommission mit Einspruch anfechten. Die
  Landesschiedskommission hat innerhalb von sechs Monaten nach Einlangen des Einspruches über diesen zu entscheiden. Der
  Einspruch hat bis zum Tag der Entscheidung der Landesschiedskommission aufschiebende Wirkung.“
* **§ 342c Abs 10 ASVG:** „Im Falle einer Kündigung nach Abs. 8 Z 4 sind die von der Primärversorgungseinheit oder der/dem
  gekündigte/n freiberuflich tätige/n Ärztin oder Arzt im Vertrauen auf die Treffsicherheit der Planung eingegangenen
  Verpflichtungen zu berücksichtigen, indem angemessene finanzielle Abgeltungen geleistet werden oder für die Kündigung eine
  Frist von mindestens drei Jahren einzuhalten ist.“

## Rechtsprechung

RIS abgefragt am 29. Dezember 2026: Justiz ‚ASVG §343‘ (14 Treffer, 10 gelesen), VwGH ‚ASVG §343‘ (14 Treffer; mit den Suchworten
Kündigung und Verurteilung je 3 Treffer gelesen), VfGH ‚ASVG §343‘ (34 Treffer, 20 Kurzangaben gesehen, mit Suchwort Altersgrenze 2
gelesen).
* **VwGH Ro 2018/08/0002** (`ECLI:AT:VWGH:2018:RO2018080002.J01`): Ein Einzelvertragsverhältnis iSd § 343 Abs 4 gibt es nur,
  wenn ein unter Beteiligung einer Ärztekammer geschlossener Gesamtvertrag besteht. Eingabe `gesamtvertragMitKammer`.
* **VwGH Ro 2014/08/0076** (`ECLI:AT:VWGH:2017:RO2014080076.J01`): »Davon ausgehend liegt (auch) dem von § 343 Abs. 2 Z 5 ASVG
  vorausgesetzten Tatbestandsmerkmal der Verurteilung wegen eines "groben Verschuldens" offenkundig das Verständnis zugrunde,
  dass eine Verurteilung wegen einer mit Vorsatz oder grober Fahrlässigkeit begangenen gerichtlich strafbaren Handlung (oder
  Unterlassung) vorliegen muss«. Modell `Schuldform`.
* **VfGH B390/2012** (`ECLI:AT:VFGH:2014:B390.2012`): Leitsatz zur »abschließende[n] Regelung der Gründe für die Beendigung
  eines Einzelvertrages im ASVG; Befristung eines Vertragsverhältnisses kein gesetzlicher Endigungsgrund«. Zur damals geltenden
  Fassung ergangen; das Modell wendet es auf den gleich gebauten Abs 2 an.
* **VwGH Ro 2017/08/0008** (`ECLI:AT:VWGH:2017:RO2017080008.J03`): Die Wirksamkeit einer Kündigung nach Abs 4 prüft die
  Landesschiedskommission, die übrigen Streitigkeiten die paritätische Schiedskommission (siehe `ASVG.Schiedskommissionen344`).
* **OGH RS0127298** (`ECLI:AT:OGH0002:2011:RS0127298`): »Ein Rechtsanspruch des bestqualifizierten Bewerbers um eine
  Kassenplanstelle gegenüber dem Krankenversicherungsträger auf Abschluss eines Einzelvertrags besteht nicht«. Die Auswahl ist
  nicht gerechnet.
* **OGH RS0109232** (`ECLI:AT:OGH0002:1997:RS0109232`): Verweigert die Kasse die Zustimmung zur aufschiebenden Wirkung, übt sie
  ein Recht aus; die Grenze ist das Schikaneverbot. Das Modell nimmt die Zustimmung als Eingabe.

## Befunde

* **Die Kasse kann nicht einfach kündigen** (`asvg_kasse_nie_ohne_grund`): Ohne wiederholte nicht unerhebliche oder
  schwerwiegende Verletzung, ohne Schriftform oder ohne Gründe ist ihre Kündigung nicht wirksam; der Arzt braucht keinen Grund.
* **Befristung beendet keinen Kassenvertrag** (`asvg_befristung_kein_grund`): Nach VfGH B390/2012 sind die Gründe im Gesetz
  abschließend.
* **Die Altersgrenze wirkt erst zum Quartalsende** (`asvg_altersgrenze_quartalsende`).

## Annahmen

* Die Fristen ab Zugang oder Rechtskraft (zwei, vier und acht Wochen) zählen Kalendertage ab diesem Tag (§ 902 ABGB). Für den
  Einspruch ist offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt (`rechtzeitigAvgOderArt5`), für die übrigen wird Art 5 EuFrÜb
  angewendet.
* Eine Kündigung wirkt zum 31. März, 30. Juni, 30. September oder 31. Dezember, wenn sie drei Monate davor zugegangen ist.
* Ob das 70. Lebensjahr mit Beginn des Geburtstags (§ 903 ABGB) oder mit Ablauf des Vortags (VwGH 95/08/0240) vollendet ist,
  entscheidet an der Quartalsgrenze; fällt das Ergebnis verschieden aus, ist es `none`.
* Die Fristenunterbrechung durch die COVID-19-Gesetze 2020 ist nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 10008147/p343/abs1/satz1: Zuständigkeit für Ausschreibung und Auswahlverfahren, Organisation.
* @nicht-modelliert 10008147/p343/abs1/satz2: Auswahl nach Gesamtvertrag im Einvernehmen mit der Ärztekammer, Verfahren.
* @nicht-modelliert 10008147/p343/abs1a: Reihungskriterien-Verordnung, eigene Rechtsquelle.
* @nicht-modelliert 10008147/p343/abs2/s1/satz2: Wiederaufnahme nur mit Zustimmung der Träger, Verfahren.
* @nicht-modelliert 10008147/p343/abs2/s1/satz3: Keine bedingte Nachsicht nach § 44 Abs 2 StGB, Strafrecht.
* @nicht-modelliert 10008147/p343/abs2/s1/satz4: Zeitpunkt im Fall der Z 9 (mit der Nachbesetzung der Planstelle); `erlischt` sagt nur, dass der
  Vertrag erlischt, nicht wann.
* @nicht-modelliert 10008147/p343/abs4/satz8: Anmerkung des RIS zu einem aufgehobenen Absatz.
* @nicht-modelliert 10008147/p343/abs2a: Bestehende Verträge bleiben von der RSG-Verordnung unberührt, Bestandsschutz ohne Rechtsfolge im Einzelfall.
* @nicht-modelliert 10008147/p343/abs3/satz3: Wiederaufnahme nur mit Zustimmung der Träger, Verfahren.
* @nicht-modelliert 10008147/p342c/abs1-3: Verweis auf das Primärversorgungsgesetz und Nichtanwendung des § 343, Zuordnung der Regeln.
* @nicht-modelliert 10008147/p342c/abs4/s1/satz1: Informationspflicht der Vertragspartner.
* @nicht-modelliert 10008147/p342c/abs4/s1/satz3-4: Wiederaufnahme und Ausschluss der Nachsicht, wie § 343 Abs 2.
* @nicht-modelliert 10008147/p342c/abs7/satz3: Schlichtungsversuch vor der Kündigung; welche Folge sein Fehlen hat, sagt der Satz nicht.
* @nicht-modelliert 10008147/p342c/abs8/s1/satz5: Aufschiebende Wirkung der Beschwerde ans Bundesverwaltungsgericht, wie § 343 Abs 4.
* @nicht-modelliert 10008147/p342c/abs12/satz4-6: Mitnahme und Nachbesetzung der Planstelle, Altersgrenze wie § 342 Abs 1 Z 10.
* @nicht-modelliert 10008147/p342c/abs13: Sonderverträge ohne Gesamtvertrag, sinngemäße Anwendung.
* @nicht-modelliert 10008147/p343/abs4/satz7: Aufschiebende Wirkung der Beschwerde nur mit Zustimmung der Kasse; die Zustimmung entscheidet
  allein, es gibt nichts zu rechnen.

* @nicht-modelliert 10008147/p709/abs1: Inkrafttreten.
* @nicht-modelliert 10008147/p709/abs2/satz2: Die Altersgrenze ist anzuwenden; gerechnet in `altersende`.
* @nicht-modelliert 10008147/p709/abs3: Übergangsweise pauschale Honorierung, Vertragsinhalt und Berichtspflicht.

Mutationsprüfung (`tools/mutiere.py`): alle 166 gültigen Mutanten getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 342c, 343 ASVG, VwGH Ro 2018/08/0002, VfGH B390/2012 | `asvg_kasse_nie_ohne_grund`, `asvg_befristung_kein_grund`, `asvg_altersgrenze_quartalsende`

namespace AustrianLawLean.ASVG.Einzelvertrag343

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel rechtzeitigAvgOderArt5 rechtzeitigMitOderOhneVerschiebung)

/-! ## Vertragsfähigkeit (§ 343 Abs 1 Satz 3) -/

/-- § 343 Abs 1 Satz 3: Mit approbierten Ärzten ohne das Recht nach Art 29 RL 2005/36/EG ist kein Einzelvertrag möglich.
    `none`: kein Hindernis aus diesem Satz.
    @key p343/abs1/satz3 -/
def einzelvertragAusgeschlossen (approbiert rechtNachArt29 : Bool) : Option Bool :=
  if approbiert && !rechtNachArt29 then some true else none

example : einzelvertragAusgeschlossen true false = some true ∧ einzelvertragAusgeschlossen true true = none ∧
    einzelvertragAusgeschlossen false false = none := by decide

/-! ## Erlöschen ohne Kündigung (§ 343 Abs 2, § 342c Abs 4) -/

/-- Schuldform einer Verurteilung. -/
inductive Schuldform where
  | vorsatz
  | grobeFahrlaessigkeit
  | leichteFahrlaessigkeit
  deriving DecidableEq, Repr

/-- Ein Ereignis, das einen Kassenvertrag beenden könnte. -/
inductive Ereignis where
  /-- Die Kasse wird aufgelöst (Z 1). -/
  | traegerAufgeloest
  /-- Gesetzliche Einschränkung der Kasse; `kommtNichtMehrInFrage`: die Tätigkeit kommt nicht mehr in Frage (Z 2). -/
  | gesetzlicheEinschraenkung (kommtNichtMehrInFrage : Bool)
  /-- Tod des Arztes (Z 3). -/
  | tod
  /-- Auflösung der Gruppenpraxis (Z 3) oder der Primärversorgungseinheit (§ 342c Abs 4 Z 3). -/
  | praxisAufgeloest
  /-- Rechtskräftige Verurteilung (Z 4): Vorsatz, Freiheitsstrafe in Monaten, Bereicherungsvorsatz. -/
  | verurteilung (vorsatz : Bool) (freiheitsstrafeMonate : Nat) (bereicherungsvorsatz : Bool)
  /-- Strafgerichtliche Verurteilung im Zusammenhang mit der Berufsausübung (Z 5). -/
  | berufsVerurteilung (imBeruf : Bool) (schuld : Schuldform)
  /-- Zivilurteile mit festgestelltem Verschulden in der vertraglichen Tätigkeit (Z 6): Anzahl. -/
  | zivilurteileMitVerschulden (anzahl : Nat)
  /-- Die Altersgrenze ist erreicht (Z 7). -/
  | altersgrenze
  /-- Verstoß gegen § 342a Abs 3 Z 1 lit a oder Z 2 (Z 8, nur Einzelvertrag nach § 343). -/
  | verstossGruppenpraxisRegel
  /-- Kündigung des Vertrags mit einem anderen Träger (Z 9). -/
  | kuendigungAndererKasse
  /-- Eine vereinbarte Befristung läuft ab. -/
  | befristungAbgelaufen
  deriving DecidableEq, Repr

/-- Erlischt der Einzelvertrag ohne Kündigung? § 343 Abs 2; eine Befristung ist kein Grund (VfGH B390/2012).
    @key p343/abs2/satz1
    @key p343/abs2/z1
    @key p343/abs2/z2
    @key p343/abs2/z3
    @key p343/abs2/z4
    @key p343/abs2/z5
    @key p343/abs2/z6
    @key p343/abs2/z7
    @key p343/abs2/z8
    @key p343/abs2/z9 -/
def erlischt : Ereignis → Bool
  | .traegerAufgeloest => true
  | .gesetzlicheEinschraenkung k => k
  | .tod => true
  | .praxisAufgeloest => true
  | .verurteilung v m b => (v && decide (12 < m)) || b
  | .berufsVerurteilung i s => i && (s == .vorsatz || s == .grobeFahrlaessigkeit)
  | .zivilurteileMitVerschulden n => decide (2 ≤ n)
  | .altersgrenze => true
  | .verstossGruppenpraxisRegel => true
  | .kuendigungAndererKasse => true
  | .befristungAbgelaufen => false

/-- Erlischt ein Primärversorgungsvertrag? § 342c Abs 4 nennt dieselben Fälle wie Abs 2 Z 1, 2, 4 bis 7 und die Auflösung der
    Einheit (Z 3); Tod, Z 8 und Z 9 stehen dort nicht (`none`).
    @key p342c/abs4/satz1
    @key p342c/abs4/z1
    @key p342c/abs4/z2
    @key p342c/abs4/z3
    @key p342c/abs4/z4
    @key p342c/abs4/z5
    @key p342c/abs4/z6
    @key p342c/abs4/z7 -/
def pveErlischt : Ereignis → Option Bool
  | .tod => none
  | .verstossGruppenpraxisRegel => none
  | .kuendigungAndererKasse => none
  | .befristungAbgelaufen => none
  | e => some (erlischt e)

/-- Jede gesetzliche Alternative: Z 1 bis 9, beidseitig an den Grenzen. -/
example : erlischt .traegerAufgeloest = true ∧ erlischt (.gesetzlicheEinschraenkung false) = false ∧
    erlischt (.gesetzlicheEinschraenkung true) = true ∧ erlischt .tod = true ∧ erlischt .praxisAufgeloest = true ∧
    erlischt (.verurteilung true 13 false) = true ∧ erlischt (.verurteilung true 12 false) = false ∧
    erlischt (.verurteilung false 24 false) = false ∧ erlischt (.verurteilung false 0 true) = true := by decide

example : erlischt (.berufsVerurteilung true .vorsatz) = true ∧ pveErlischt .verstossGruppenpraxisRegel = none := by decide

example : erlischt (.berufsVerurteilung true .grobeFahrlaessigkeit) = true ∧
    erlischt (.berufsVerurteilung true .leichteFahrlaessigkeit) = false ∧
    erlischt (.berufsVerurteilung false .vorsatz) = false ∧ erlischt (.zivilurteileMitVerschulden 1) = false ∧
    erlischt (.zivilurteileMitVerschulden 2) = true ∧ erlischt .altersgrenze = true ∧
    erlischt .verstossGruppenpraxisRegel = true ∧ erlischt .kuendigungAndererKasse = true := by decide

example : pveErlischt .altersgrenze = some true ∧ pveErlischt .tod = none ∧ pveErlischt .kuendigungAndererKasse = none ∧
    pveErlischt (.zivilurteileMitVerschulden 1) = some false := by decide

/-- Befund (VfGH B390/2012): Eine vereinbarte Befristung beendet den Kassenvertrag nicht. -/
theorem asvg_befristung_kein_grund : erlischt .befristungAbgelaufen = false ∧ pveErlischt .befristungAbgelaufen = none := by
  decide

/-! ## Die Altersgrenze wirkt zum Quartalsende (§ 343 Abs 2 Z 7) -/

/-- Letzter Tag des Kalendervierteljahres, in dem `d` liegt. -/
def quartalsende (d : Datum) : Datum :=
  if d.monat ≤ 3 then ⟨d.jahr, 3, 31⟩
  else if d.monat ≤ 6 then ⟨d.jahr, 6, 30⟩
  else if d.monat ≤ 9 then ⟨d.jahr, 9, 30⟩
  else ⟨d.jahr, 12, 31⟩

/-- § 343 Abs 2 Z 7: Der Tag, mit dessen Ablauf der Vertrag wegen der Altersgrenze `grenze` (volle Jahre) erlischt: das Ende
    des Kalendervierteljahres, in dem sie erreicht wird. `none`: die beiden Lesarten der Vollendung (Geburtstag oder Vortag)
    führen in verschiedene Quartale.
    @key p343/abs2/z7
    @key p342c/abs4/z7 -/
def altersende (geburt : Datum) (grenze : Nat) : Option Datum :=
  let tag := Datum.geburtstag geburt grenze
  if quartalsende tag == quartalsende (Datum.vortag tag) then some (quartalsende tag) else none

/-- Die Quartalsgrenzen. -/
example : quartalsende ⟨2027, 3, 31⟩ = ⟨2027, 3, 31⟩ ∧ quartalsende ⟨2027, 4, 1⟩ = ⟨2027, 6, 30⟩ ∧
    quartalsende ⟨2027, 6, 30⟩ = ⟨2027, 6, 30⟩ ∧ quartalsende ⟨2027, 7, 1⟩ = ⟨2027, 9, 30⟩ ∧
    quartalsende ⟨2027, 9, 30⟩ = ⟨2027, 9, 30⟩ ∧ quartalsende ⟨2027, 10, 1⟩ = ⟨2027, 12, 31⟩ := by decide

example : altersende ⟨1958, 5, 17⟩ 70 = some ⟨2028, 6, 30⟩ ∧ altersende ⟨1958, 4, 2⟩ 70 = some ⟨2028, 6, 30⟩ ∧
    altersende ⟨1958, 4, 1⟩ 70 = none ∧ altersende ⟨1958, 3, 31⟩ 70 = some ⟨2028, 3, 31⟩ := by decide +kernel

/-- Befund: Der Vertrag endet nicht am Geburtstag, sondern mit dem Quartal; wer am 17. Mai 70 wird, ordiniert noch bis 30. Juni
    mit Kassenvertrag. -/
theorem asvg_altersgrenze_quartalsende : altersende ⟨1958, 5, 17⟩ 70 = some ⟨2028, 6, 30⟩ ∧
    Gesamtvertrag341.altersgrenzeJahre none true = some 70 := by decide +kernel

/-! ## Abwendung in der Gruppenpraxis (§ 343 Abs 2 Schlussteil, Abs 3) -/

/-- Ist eine Handlung am Tag `tag` innerhalb von `wochen` Wochen ab `beginn` (Art 5 EuFrÜb)? -/
def innerhalbWochen (wochen : Nat) (beginn tag : Datum) : Wertung :=
  (Regel.zivilrecht.ende (argKalender .offen) (Datum.plusTage beginn (7 * wochen)).toTag).rechtzeitig tag.toTag

/-- Fällt das Fristende auf den Karfreitag, ist offen, ob es rückt. -/
example : innerhalbWochen 4 ⟨2026, 3, 6⟩ ⟨2026, 4, 4⟩ = offen := by decide +kernel

/-- § 343 Abs 2 Schlussteil: Eine Gruppenpraxis kann in den Fällen der Z 4 bis 7 das Erlöschen durch Ausschluss des
    Gesellschafters innerhalb von vier Wochen (ab Rechtskraft, bei Z 7 nach Quartalsende) verhindern. `none`: der Fall ist
    keiner dieser Fälle oder kein Ausschluss erklärt.
    @key p343/abs2/s1/satz1
    @key p342c/abs4/s1/satz2 -/
def ausschlussVerhindertErloeschen (e : Ereignis) (gruppenpraxis : Bool) (beginn : Datum) (ausschluss : Option Datum) :
    Option Wertung :=
  match ausschluss with
  | none => none
  | some tag =>
    match e with
    | .verurteilung _ _ _ | .berufsVerurteilung _ _ | .zivilurteileMitVerschulden _ | .altersgrenze =>
      if gruppenpraxis && erlischt e then some (innerhalbWochen 4 beginn tag) else none
    | _ => none

example : ausschlussVerhindertErloeschen .altersgrenze true ⟨2026, 6, 30⟩ (some ⟨2026, 7, 28⟩) = some ja ∧
    ausschlussVerhindertErloeschen .altersgrenze true ⟨2026, 6, 30⟩ (some ⟨2026, 7, 29⟩) = some nein ∧
    ausschlussVerhindertErloeschen .altersgrenze false ⟨2026, 6, 30⟩ (some ⟨2026, 7, 1⟩) = none ∧
    ausschlussVerhindertErloeschen .tod true ⟨2026, 6, 30⟩ (some ⟨2026, 7, 1⟩) = none ∧
    ausschlussVerhindertErloeschen .altersgrenze true ⟨2026, 6, 30⟩ none = none := by decide +kernel

/-- § 343 Abs 3: Muss die Kasse den Vertrag auflösen? Bei Verlust der Berufsberechtigung, anfänglichem Fehlen oder wenn im
    Einvernehmen mit der Ärztekammer festgestellt ist, dass die Voraussetzungen von Anfang an fehlten; nicht, wenn die
    Gruppenpraxis den Gesellschafter binnen vier Wochen ausschließt. Ein Ergebnis `some false` heißt, keine Pflicht.
    @key p343/abs3/satz1
    @key p343/abs3/satz2
    @key p342c/abs6/satz1
    @key p342c/abs6/satz2 -/
def aufloesungPflicht (berechtigungVerloren fehlteVonAnfang voraussetzungenFehltenFestgestellt : Bool)
    (rechtzeitigAusgeschlossen : Option Wertung) : Wertung :=
  if !(berechtigungVerloren || fehlteVonAnfang || voraussetzungenFehltenFestgestellt) then nein
  else match rechtzeitigAusgeschlossen with
    | none => ja
    | some w => nicht w

example : aufloesungPflicht true false false none = ja ∧ aufloesungPflicht false false false none = nein ∧
    aufloesungPflicht false true false none = ja ∧ aufloesungPflicht false false true none = ja ∧
    aufloesungPflicht true false false (some ja) = nein ∧ aufloesungPflicht true false false (some nein) = ja ∧
    aufloesungPflicht true false false (some offen) = offen := by decide

/-! ## Kündigung (§ 343 Abs 4) -/

/-- Wer kündigt. -/
inductive Kuendigender where
  | arzt
  | kasse
  deriving DecidableEq, Repr

/-- Eine Kündigung des Einzelvertrags. -/
structure Kuendigung where
  wer : Kuendigender
  /-- Zugang der Erklärung. -/
  zugang : Datum
  /-- Zu welchem Tag gekündigt wird. -/
  ende : Datum
  /-- Schriftlich (bei der Kasse Pflicht). -/
  schriftlich : Bool
  /-- Gründe angegeben (bei der Kasse Pflicht). -/
  gruendeAngegeben : Bool
  /-- Wiederholte nicht unerhebliche Vertrags- oder Berufspflichtverletzungen. -/
  wiederholtNichtUnerheblich : Wertung
  /-- Schwerwiegende Vertrags- oder Berufspflichtverletzung. -/
  schwerwiegend : Wertung
  deriving DecidableEq, Repr

/-- Kalendervierteljahresende als Kündigungstermin mit drei Monaten Frist. -/
def terminEingehalten (zugang ende : Datum) : Bool :=
  quartalsende ende == ende && (Datum.plusMonate zugang 3).le ende

/-- § 343 Abs 4 Satz 1 und 2: Ist die Kündigung wirksam? Der Arzt braucht nur Frist und Termin; die Kasse dazu Schriftform,
    Gründe und eine wiederholte nicht unerhebliche oder schwerwiegende Pflichtverletzung. `none`: ohne einen Gesamtvertrag mit
    der Ärztekammer gibt es keine Kündigung nach Abs 4 (VwGH Ro 2018/08/0002). Ob die Kündigung angefochten wird, ändert nur
    die Zeit (`einspruchRechtzeitig`), nicht dieses Ergebnis.
    @key p343/abs4/satz1
    @key p343/abs4/satz2 -/
def kuendigungWirksam (gesamtvertragMitKammer : Bool) (k : Kuendigung) : Option Wertung :=
  if !gesamtvertragMitKammer then none
  else some <|
    match k.wer with
    | .arzt => ofBool (terminEingehalten k.zugang k.ende)
    | .kasse =>
      und (ofBool (terminEingehalten k.zugang k.ende && k.schriftlich && k.gruendeAngegeben))
        (oder k.wiederholtNichtUnerheblich k.schwerwiegend)

/-- Eine Kündigung der Kasse wegen schwerwiegender Verletzung. -/
def beispiel : Kuendigung :=
  ⟨.kasse, ⟨2027, 3, 31⟩, ⟨2027, 6, 30⟩, true, true, nein, ja⟩

example : kuendigungWirksam true beispiel = some ja ∧
    kuendigungWirksam true { beispiel with zugang := ⟨2027, 4, 1⟩ } = some nein ∧
    kuendigungWirksam true { beispiel with ende := ⟨2027, 7, 31⟩ } = some nein ∧
    kuendigungWirksam true { beispiel with schriftlich := false } = some nein ∧
    kuendigungWirksam true { beispiel with gruendeAngegeben := false } = some nein ∧
    kuendigungWirksam true { beispiel with schwerwiegend := nein } = some nein ∧
    kuendigungWirksam true { beispiel with schwerwiegend := offen } = some offen ∧
    kuendigungWirksam true { beispiel with schwerwiegend := nein, wiederholtNichtUnerheblich := ja } = some ja ∧
    kuendigungWirksam true { beispiel with wer := .arzt, schwerwiegend := nein, schriftlich := false } = some ja ∧
    kuendigungWirksam false beispiel = none := by decide +kernel

/-- Befund: Die Kasse kann nie ohne Grund kündigen; fehlt jede Pflichtverletzung, ist ihre Kündigung unwirksam. -/
theorem asvg_kasse_nie_ohne_grund (k : Kuendigung) (h : k.wer = .kasse) (h1 : k.wiederholtNichtUnerheblich = nein)
    (h2 : k.schwerwiegend = nein) : kuendigungWirksam true k = some nein := by
  rcases k with ⟨w, z, e, s, g, a, b⟩
  dsimp only at h h1 h2
  subst h h1 h2
  cases hx : terminEingehalten z e && s && g <;> simp [kuendigungWirksam, hx, ofBool, und, oder]

/-! ## Einspruch und Verfahren (§ 343 Abs 4 Satz 3 bis 7) -/

/-- § 343 Abs 4 Satz 3: Einspruch bei der Landesschiedskommission innerhalb von zwei Wochen ab Zugang der Kündigung.
    Dasselbe gilt für die Primärversorgungseinheit (§ 342c Abs 8 Schlussteil, mit aufschiebender Wirkung).
    @key p343/abs4/satz3
    @key p342c/abs8/s1/satz1
    @key p342c/abs8/s1/satz2
    @key p342c/abs8/s1/satz3 -/
def einspruchRechtzeitig (zugang einspruch : Datum) : Wertung :=
  rechtzeitigAvgOderArt5 (Datum.plusTage zugang 14) einspruch

example : einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = ja ∧ einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = nein ∧
    einspruchRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 25⟩ = offen := by decide +kernel

/-- § 343 Abs 4 Satz 5: Der rechtzeitige Einspruch hält den Vertrag bis zur Entscheidung aufrecht.
    @key p343/abs4/satz5 -/
def vertragBestehtWegenEinspruch (rechtzeitig : Wertung) (lskEntschieden : Bool) : Wertung :=
  if lskEntschieden then nein else rechtzeitig

example : vertragBestehtWegenEinspruch ja false = ja ∧ vertragBestehtWegenEinspruch ja true = nein ∧
    vertragBestehtWegenEinspruch nein false = nein := by decide

/-- § 343 Abs 4 Satz 4: Die Landesschiedskommission ist säumig, wenn sie nicht binnen sechs Monaten nach Einlangen entscheidet.
    Fällt das Fristende auf einen freien Tag, ist bis zum nächsten Werktag offen, ob sie schon säumig ist.
    @key p343/abs4/satz4 -/
def lskSaeumig (einlangen heute : Datum) (entschieden : Bool) : Wertung :=
  und (ofBool (!entschieden)) (nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einlangen 6) heute))

example : lskSaeumig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ false = nein ∧ lskSaeumig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ false = ja ∧
    lskSaeumig ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ true = nein ∧ lskSaeumig ⟨2027, 3, 4⟩ ⟨2027, 9, 6⟩ false = offen := by decide +kernel

/-- § 343 Abs 4 Satz 6 und § 342c Abs 8 Schlussteil Satz 4: Eine Gruppenpraxis (Primärversorgungseinheit) wendet die
    Kündigung ab, wenn sie binnen acht Wochen ab Rechtskraft den ausschließlich Verantwortlichen ausschließt. `none`: kein
    alleiniger Verursacher, kein Ausschluss.
    @key p343/abs4/satz6
    @key p342c/abs8/s1/satz4 -/
def kuendigungAbgewendet (alleinVerursacht : Bool) (rechtskraft : Datum) (ausschluss : Option Datum) : Option Wertung :=
  if alleinVerursacht then ausschluss.map (innerhalbWochen 8 rechtskraft) else none

example : kuendigungAbgewendet true ⟨2026, 3, 2⟩ (some ⟨2026, 4, 27⟩) = some ja ∧
    kuendigungAbgewendet true ⟨2026, 3, 2⟩ (some ⟨2026, 4, 28⟩) = some nein ∧
    kuendigungAbgewendet false ⟨2026, 3, 2⟩ (some ⟨2026, 4, 1⟩) = none ∧
    kuendigungAbgewendet true ⟨2026, 3, 2⟩ none = none := by decide +kernel

/-! ## Primärversorgung: Kündigung (§ 342c Abs 7 bis 11) -/

/-- Ein Kündigungsgrund nach § 342c Abs 8. -/
inductive PveGrund where
  /-- Wiederholte nicht unerhebliche oder schwerwiegende Vertrags- oder Berufspflichtverletzungen (Z 1). -/
  | pflichtverletzung (festgestellt : Wertung)
  /-- Nichterfüllung vereinbarter Leistungen (Z 2). -/
  | leistungNichtErfuellt (festgestellt : Wertung)
  /-- Organisations- oder Konzeptänderung entgegen den Planungsvorgaben (Z 3). -/
  | aenderungGegenPlanung (festgestellt : Wertung)
  /-- Wegfall oder wesentliche Änderung der Auswahlvoraussetzungen (Z 4). Bei bloßer Änderung nur, wenn binnen eines Jahres
      keine Vertragsänderung zustande kommt. -/
  | voraussetzungenWeg (weggefallen : Wertung) (wesentlichGeaendert : Wertung) (einJahrOhneAenderungVerstrichen : Bool)
  deriving DecidableEq, Repr

/-- § 342c Abs 8: Liegt der Grund vor, der die Kasse zur Kündigung berechtigt?
    @key p342c/abs8/satz1
    @key p342c/abs8/z1
    @key p342c/abs8/z2
    @key p342c/abs8/z3
    @key p342c/abs8/z4
    @key p342c/abs9/satz1
    @key p342c/abs9/satz2 -/
def pveKuendigungsgrund (einzelvertrag : Bool) : PveGrund → Wertung
  | .pflichtverletzung f => f
  | .leistungNichtErfuellt f => f
  | .aenderungGegenPlanung f => if einzelvertrag then nein else f
  | .voraussetzungenWeg weg aend jahr => oder weg (if jahr then aend else nein)

example : pveKuendigungsgrund false (.pflichtverletzung ja) = ja ∧ pveKuendigungsgrund false (.leistungNichtErfuellt ja) = ja ∧
    pveKuendigungsgrund false (.aenderungGegenPlanung ja) = ja ∧ pveKuendigungsgrund true (.aenderungGegenPlanung ja) = nein ∧
    pveKuendigungsgrund true (.pflichtverletzung offen) = offen ∧
    pveKuendigungsgrund false (.voraussetzungenWeg ja nein false) = ja ∧
    pveKuendigungsgrund false (.voraussetzungenWeg nein ja false) = nein ∧
    pveKuendigungsgrund false (.voraussetzungenWeg nein ja true) = ja := by decide

/-- § 342c Abs 7 Satz 1 und 2, Abs 10: Termin und Form einer Kündigung eines Primärversorgungsvertrags: schriftlich mit Gründen
    zum Quartalsende mit drei Monaten Frist; die Frist gilt nicht im Fall des Abs 8 Z 4 (`z4`).
    @key p342c/abs7/satz1
    @key p342c/abs7/satz2 -/
def pveFormUndTermin (z4 schriftlich gruendeAngegeben : Bool) (zugang ende : Datum) : Bool :=
  schriftlich && gruendeAngegeben && (z4 || terminEingehalten zugang ende)

example : pveFormUndTermin false true true ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = true ∧
    pveFormUndTermin false true true ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = false ∧
    pveFormUndTermin true true true ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = true ∧
    pveFormUndTermin true false true ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = false := by decide +kernel

/-- § 342c Abs 10: Bei einer Kündigung nach Abs 8 Z 4 braucht es angemessene finanzielle Abgeltung oder eine Frist von
    mindestens drei Jahren.
    @key p342c/abs10 -/
def z4VertrauenGewahrt (angemesseneAbgeltung : Wertung) (fristJahre : Nat) : Wertung :=
  oder angemesseneAbgeltung (ofBool (decide (3 ≤ fristJahre)))

example : z4VertrauenGewahrt nein 3 = ja ∧ z4VertrauenGewahrt nein 2 = nein ∧ z4VertrauenGewahrt ja 0 = ja ∧
    z4VertrauenGewahrt offen 1 = offen := by decide

/-- § 342c Abs 11: Ein Kassenvertrag eines Arztes für Allgemeinmedizin, nach Inkrafttreten des Primärversorgungsgesetzes
    geschlossen, kann nach § 343 Abs 4 gekündigt werden, wenn die Einheit bei der Ausschreibung im RSG abgebildet war und er
    die Beteiligung entgegen der Zusage ablehnt, solange die Zusage bindet (fünf Jahre oder die abweichende Frist der
    Ausschreibung). `none`: dieser Grund greift nicht.
    @key p342c/abs11/satz1
    @key p342c/abs11/satz2 -/
def pveZusageKuendigung (vertragNachPrimvg planungAbgebildet beteiligungAbgelehnt : Bool) (jahreSeitZusage : Nat)
    (abweichendeFristJahre : Option Nat) : Option Bool :=
  if vertragNachPrimvg && planungAbgebildet && beteiligungAbgelehnt
      && decide (jahreSeitZusage < abweichendeFristJahre.getD 5) then some true else none

example : pveZusageKuendigung true true true 4 none = some true ∧ pveZusageKuendigung true true true 5 none = none ∧
    pveZusageKuendigung true true true 5 (some 6) = some true ∧ pveZusageKuendigung false true true 1 none = none ∧
    pveZusageKuendigung true false true 1 none = none ∧ pveZusageKuendigung true true false 1 none = none := by decide

/-- § 342c Abs 12: Beim Zusammenschluss erlöschen die bisherigen Einzelverträge; sie leben wieder auf bei Kündigung nach Abs 8
    Z 4, bei Auflösung oder Ausscheiden innerhalb von drei Jahren ab Invertragnahme, bei Invertragnahme bis 31. Dezember 2025
    innerhalb von fünf Jahren (§ 709 Abs 2). `none`: kein Zusammenschluss, oder das Ereignis liegt vor der Invertragnahme.
    @key p342c/abs5
    @key p342c/abs12/satz1
    @key p342c/abs12/satz2
    @key p342c/abs12/satz3
    @key p709/abs2/satz1 -/
def fruehererEinzelvertragLebtAuf (zusammengeschlossen kuendigungZ4 aufloesungOderAusscheiden : Bool)
    (invertragnahme ereignis : Datum) : Option Bool :=
  if !zusammengeschlossen || ereignis.lt invertragnahme then none
  else
    let jahre := if invertragnahme.le ⟨2025, 12, 31⟩ then 5 else 3
    some (kuendigungZ4 || (aufloesungOderAusscheiden && ereignis.le (Datum.plusJahre invertragnahme jahre)))

example : fruehererEinzelvertragLebtAuf true true false ⟨2027, 3, 1⟩ ⟨2034, 3, 1⟩ = some true ∧
    fruehererEinzelvertragLebtAuf true false true ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = some true ∧
    fruehererEinzelvertragLebtAuf true false true ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ = some false ∧
    fruehererEinzelvertragLebtAuf true false true ⟨2025, 12, 31⟩ ⟨2030, 12, 31⟩ = some true ∧
    fruehererEinzelvertragLebtAuf true false true ⟨2025, 12, 31⟩ ⟨2031, 1, 1⟩ = some false ∧
    fruehererEinzelvertragLebtAuf true false true ⟨2026, 1, 1⟩ ⟨2029, 1, 2⟩ = some false ∧
    fruehererEinzelvertragLebtAuf true false false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some false ∧
    fruehererEinzelvertragLebtAuf true true true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧
    fruehererEinzelvertragLebtAuf false true true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = none := by decide +kernel

/-- § 342c Abs 7 Satz 2: Die Kündigung mit der Österreichischen Gesundheitskasse löst auch die Verträge mit den übrigen
    Krankenversicherungsträgern auf. `none`: die Kündigung eines anderen Trägers sagt darüber nichts.
    @key p342c/abs7/satz2
    @key p342c/abs7/satz4 -/
def kuendigungOegkWirktFuerAlle (gekuendigtMitOegk : Bool) : Option Bool :=
  if gekuendigtMitOegk then some true else none

example : kuendigungOegkWirktFuerAlle true = some true ∧ kuendigungOegkWirktFuerAlle false = none := by decide

end AustrianLawLean.ASVG.Einzelvertrag343
