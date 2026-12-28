import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Was Beschäftigte für die Sicherheit tun müssen, und Arbeitsunfälle (§§ 15, 16 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 15 (`NOR40144395`), § 16 (`NOR40196055`).

Dazu aus dem Allgemeinen Sozialversicherungsgesetz (Gesetzesnummer 10008147): § 363 (`NOR40264362`).

* **Beschäftigte:** Schutzausrüstung tragen, Schutzeinrichtungen nicht entfernen, nicht berauscht arbeiten und Unfälle, Beinaheunfälle und Defekte sofort melden.
* **Strafe:** bis 250 Euro, im Wiederholungsfall bis 413 Euro, aber nur nach Aufklärung und einer nachweislichen schriftlichen Aufforderung (§ 130 Abs 4).
* **Verantwortung:** Der Arbeitgeber bleibt verantwortlich, auch wenn Beschäftigte Fehler machen.
* **Aufzeichnen:** Der Arbeitgeber muss tödliche Unfälle und solche mit mehr als drei Kalendertagen Ausfall aufzeichnen und das mindestens fünf Jahre aufheben.
* **Melden:** Einen tödlichen Arbeitsunfall und einen mit mehr als drei Tagen Arbeitsunfähigkeit muss der Arbeitgeber binnen fünf Tagen der Unfallversicherung melden (§ 363 ASVG). Bei Leiharbeit muss das der Betrieb, in dem gearbeitet wird.
* **Seit wann:** § 16 gilt in dieser Fassung seit 1. August 2017, § 15 seit 1. Jänner 2013. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §15` und `§16`.

* **OGH 8 ObA 68/23t, 17. 11. 2023** (RS0134592): Das ASchG schützt auch Kollegen voreinander. Es ist »auch von Dienstnehmern im Verhältnis zueinander« zu beachten.

## Zweifel

* **Ab wann fünf Jahre:** § 16 Abs 2 sagt nicht, ab wann die Frist läuft. Das Modell zählt ab dem Tag der Aufzeichnung. Am gleich benannten Tag nach fünf Jahren ist das Ergebnis `offen`.
* **Was „mehr als drei Kalendertage“ zählt:** Ob der Unfalltag mitzählt, sagt § 16 nicht. Die Zahl der Tage ist Eingabe; genau drei Tage neben dem Unfalltag ergeben `offen`.
* **Ab wann die fünf Tage der Meldung laufen:** § 363 Abs 1 ASVG sagt es nicht. Bis fünf Tage nach dem Unfall ist die Meldung sicher rechtzeitig, danach ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p15/abs1: allgemeine Pflicht, Schutzmaßnahmen anzuwenden.
* @nicht-modelliert 10008910/p15/abs6: selbst handeln, wenn niemand erreichbar ist.
* @nicht-modelliert 10008910/p15/abs7: gemeinsames Hinwirken auf Sicherheit.
* @nicht-modelliert 10008910/p15/abs8: Der Arbeitgeber bleibt verantwortlich, auch wenn Beschäftigte ihre Pflichten verletzen.
* @nicht-modelliert 10008910/p16/abs3: Berichte auf Verlangen des Arbeitsinspektorats.
* Meldung einer Berufskrankheit und Form der Meldung (§ 363 ASVG). Folgen im Arbeitsvertrag.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 15, 16 ASchG, § 363 ASVG: Pflichten der Beschäftigten, Strafe erst nach Aufforderung, Aufzeichnung von Arbeitsunfällen | `strafe_erst_nach_aufforderung`, `unfall_aufzeichnen`, `unfallaufzeichnung_fuenf_jahre`

namespace AustrianLawLean.ASchG.Arbeitnehmerpflichten

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Was jemand bei der Arbeit tut oder lässt. -/
inductive Verhalten where
  /-- Zur Verfügung gestellte, dem Gesetz entsprechende Schutzausrüstung nicht richtig verwenden. -/
  | ohneSchutzausruestung
  /-- Arbeitsmittel falsch benutzen. `gefahrFuerAndere`: Dadurch entsteht eine Gefahr für andere Arbeitnehmer. -/
  | arbeitsmittelFalsch (gefahrFuerAndere : Bool)
  /-- Schutzeinrichtung entfernen, abschalten oder verändern. `unbedingtNoetig`: aus arbeitstechnischen Gründen, etwa zur Reparatur. -/
  | schutzeinrichtungEntfernen (unbedingtNoetig : Bool)
  /-- Durch Alkohol, Arzneimittel oder Suchtgift berauscht. `kannGefaehrden`: Man könnte sich oder andere in diesem Zustand gefährden. `bringtInGefahr`: Man bringt sich oder andere wirklich in Gefahr. -/
  | berauscht (kannGefaehrden bringtInGefahr : Bool)
  /-- Einen Unfall, eine ernste und unmittelbare Gefahr oder einen Defekt an Schutzsystemen nicht sofort melden. -/
  | nichtGemeldet
  /-- Einen Beinaheunfall nicht sofort melden. -/
  | beinaheunfallNichtGemeldet
  deriving DecidableEq, Repr

/-- § 15 Abs 2 bis 5: Verstößt das gegen eine Pflicht der Beschäftigten?
    * @key 10008910/p15/abs2
    * @key 10008910/p15/abs3/satz1
    * @key 10008910/p15/abs3/satz2
    * @key 10008910/p15/abs4
    * @key 10008910/p15/abs5 -/
def verstoss : Verhalten → Bool
  | .schutzeinrichtungEntfernen unbedingtNoetig => !unbedingtNoetig
  | .berauscht kannGefaehrden bringtInGefahr => kannGefaehrden || bringtInGefahr
  | _ => true

/-- § 130 Abs 4: Kann der Verstoß bestraft werden? Nur nach Aufklärung und nachweislicher schriftlicher Aufforderung. Falsche Benutzung ist nur bei Gefahr für andere strafbar, ein Rausch nur, wenn man sich oder andere dadurch in Gefahr bringt (Z 5). Den Beinaheunfall nennt Z 6 nicht.
    * @key 10008910/p130/abs4/z1
    * @key 10008910/p130/abs4/z3
    * @key 10008910/p130/abs4/z4
    * @key 10008910/p130/abs4/z5
    * @key 10008910/p130/abs4/z6 -/
def strafbar (v : Verhalten) (aufgeklaert schriftlichAufgefordert : Bool) : Bool :=
  verstoss v && aufgeklaert && schriftlichAufgefordert && (match v with
    | .arbeitsmittelFalsch gefahrFuerAndere => gefahrFuerAndere
    | .berauscht _ bringtInGefahr => bringtInGefahr
    | .beinaheunfallNichtGemeldet => false
    | _ => true)

/-- Folge eines Arbeitsunfalls. -/
inductive Folge where
  | tod
  /-- Verletzung. `tage`: Kalendertage Arbeitsausfall nach dem Unfalltag. -/
  | verletzung (tage : Nat)
  /-- Niemand wurde verletzt. -/
  | beinahe
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Muss der Arbeitgeber den Unfall aufzeichnen?
    * @key 10008910/p16/abs1/satz1
    * @key 10008910/p16/abs1/z1
    * @key 10008910/p16/abs1/z2/satz1 -/
def aufzeichnen : Folge → Wertung
  | .tod => .ja
  | .verletzung tage => if 3 < tage then .ja else if tage = 3 then .offen else .nein
  | .beinahe => .nein

/-- § 16 Abs 2: Muss die Aufzeichnung an diesem Tag noch aufgehoben werden? Andere Gesetze können mehr verlangen. Liegt `heute` vor der Aufzeichnung, gibt es keine Antwort.
    * @key 10008910/p16/abs2 -/
def nochAufheben (aufzeichnung heute : Datum) : Option Wertung :=
  if heute.lt aufzeichnung then none
  else if heute.lt (aufzeichnung.plusJahre 5) then some .ja
  else if heute.le (aufzeichnung.plusJahre 5) then some .offen else some .nein

/-- § 363 Abs 1 ASVG: Muss der Unfall der Unfallversicherung gemeldet werden? `tageArbeitsunfaehig`: Tage, an denen der Verletzte ganz oder teilweise arbeitsunfähig war, nach dem Unfalltag; genau drei bleiben `offen`, weil nicht gesagt ist, ob der Unfalltag zählt. -/
def unfallVersicherungMelden (gestorben : Bool) (tageArbeitsunfaehig : Nat) : Wertung := if gestorben || decide (3 < tageArbeitsunfaehig) then .ja else if tageArbeitsunfaehig = 3 then .offen else .nein

/-- § 363 Abs 1 ASVG: Tag, bis zu dem die Meldung an die Unfallversicherung sicher rechtzeitig ist: fünf Tage nach dem Unfall. -/
def unfallmeldungSicherBis (unfall : Datum) : Datum := unfall.plusTage 5

/-- § 363 Abs 1 ASVG: Ist die Meldung rechtzeitig? Nach den fünf Tagen `offen`, siehe Zweifel. Liegt `gemeldet` vor dem Unfall, gibt es keine Antwort. -/
def unfallmeldungRechtzeitig (unfall gemeldet : Datum) : Option Wertung := if gemeldet.lt unfall then none else if gemeldet.le (unfallmeldungSicherBis unfall) then some .ja else some .offen

/-- **Strafe:** Wer ohne Helm arbeitet, kann erst nach Aufklärung und schriftlicher Aufforderung bestraft werden. -/
theorem strafe_erst_nach_aufforderung :
    strafbar .ohneSchutzausruestung true true = true ∧ strafbar .ohneSchutzausruestung true false = false ∧ strafbar .ohneSchutzausruestung false true = false ∧ verstoss .ohneSchutzausruestung = true := by decide

/-- **Berauscht oder Schutz entfernt:** Verboten ist beides. Eine Strafe für den Rausch gibt es erst, wenn man sich oder andere wirklich in Gefahr bringt. Zur Reparatur darf eine Schutzeinrichtung weg, wenn das unbedingt nötig ist. -/
theorem schutz_entfernen_und_rausch :
    verstoss (.berauscht true false) = true ∧ verstoss (.berauscht false false) = false ∧ verstoss (.berauscht false true) = true ∧ strafbar (.berauscht true false) true true = false ∧ strafbar (.berauscht true true) true true = true ∧
    verstoss (.schutzeinrichtungEntfernen false) = true ∧ verstoss (.schutzeinrichtungEntfernen true) = false ∧ strafbar (.schutzeinrichtungEntfernen false) true true = true ∧ strafbar (.schutzeinrichtungEntfernen true) true true = false := by decide

/-- **Beinaheunfall:** Auch ihn muss man sofort melden. Bestraft wird man als Arbeitnehmer dafür nicht. Eine falsch benutzte Maschine ist nur bei Gefahr für andere strafbar. -/
theorem beinaheunfall_melden :
    verstoss .beinaheunfallNichtGemeldet = true ∧ strafbar .beinaheunfallNichtGemeldet true true = false ∧ strafbar .nichtGemeldet true true = true ∧
    verstoss (.arbeitsmittelFalsch false) = true ∧ strafbar (.arbeitsmittelFalsch false) true true = false ∧ strafbar (.arbeitsmittelFalsch true) true true = true := by decide

/-- **Aufzeichnen:** Ab vier Kalendertagen Ausfall muss der Arbeitgeber den Unfall aufzeichnen, tödliche Unfälle immer. Bei genau drei Tagen nach dem Unfalltag bleibt es offen. -/
theorem unfall_aufzeichnen :
    aufzeichnen .tod = .ja ∧ aufzeichnen (.verletzung 4) = .ja ∧ aufzeichnen (.verletzung 3) = .offen ∧ aufzeichnen (.verletzung 2) = .nein ∧ aufzeichnen .beinahe = .nein := by decide

/-- **Fünf Jahre:** Eine Aufzeichnung vom 10. März 2027 muss bis 9. März 2032 aufgehoben werden, ab 11. März 2032 nicht mehr. -/
theorem unfallaufzeichnung_fuenf_jahre :
    nochAufheben ⟨2027, 3, 10⟩ ⟨2032, 3, 9⟩ = some .ja ∧ nochAufheben ⟨2027, 3, 10⟩ ⟨2032, 3, 10⟩ = some .offen ∧ nochAufheben ⟨2027, 3, 10⟩ ⟨2032, 3, 11⟩ = some .nein ∧
    nochAufheben ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = none ∧ nochAufheben ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja := by decide +kernel

/-- **Unfallversicherung:** Ab vier Tagen Arbeitsunfähigkeit und bei jedem Todesfall muss der Arbeitgeber den Unfall melden. Für einen Unfall am 10. März 2027 ist man bis 15. März auf der sicheren Seite. -/
theorem unfall_der_versicherung_melden :
    unfallVersicherungMelden true 0 = .ja ∧ unfallVersicherungMelden false 4 = .ja ∧ unfallVersicherungMelden false 3 = .offen ∧ unfallVersicherungMelden false 2 = .nein ∧ unfallmeldungSicherBis ⟨2027, 3, 10⟩ = ⟨2027, 3, 15⟩ ∧
    unfallmeldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ = some .ja ∧ unfallmeldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 16⟩ = some .offen ∧ unfallmeldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja ∧ unfallmeldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = none := by decide +kernel

end AustrianLawLean.ASchG.Arbeitnehmerpflichten
