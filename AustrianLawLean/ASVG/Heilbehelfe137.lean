import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heilbehelfe, Brillen und Hilfsmittel (§§ 137, 154 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 137 (`NOR40061065`), § 154
(`NOR40021964`). Die Beträge rechnet das Modul nur für 2026 und 2027, weil nur dafür die tägliche Höchstbeitragsgrundlage
(§ 108 Abs 3) belegt ist (231 und 247 Euro, siehe `ASVG/Beitragsgrundlage`); andere Jahre geben `none`. Die Regeln selbst haben keinen
Stichtag.

Zitate:
* **§ 137 Abs 1 ASVG:** „Brillen, orthopädische Schuheinlagen, Bruchbänder und sonstige notwendige Heilbehelfe sind dem Versicherten für
  sich und seine Angehörigen in einfacher und zweckentsprechender Ausführung nach Maßgabe der folgenden Bestimmungen zu gewähren.“
* **§ 137 Abs 2 ASVG:** „Die Kosten der Heilbehelfe werden vom Versicherungsträger nur dann übernommen, wenn sie höher sind als 20% der
  Höchstbeitragsgrundlage (§ 108 Abs. 3). 10% der Kosten, gerundet auf Cent, mindestens jedoch 20% der Höchstbeitragsgrundlage, sind vom
  Versicherten zu tragen.“
* **§ 137 Abs 2a ASVG:** „Die Kosten für Brillen und Kontaktlinsen werden vom Versicherungsträger nur dann übernommen, wenn sie höher sind
  als 60% der Höchstbeitragsgrundlage (§ 108 Abs. 3); bei Leistungen für Angehörige nach § 123 Abs. 2 Z 2 bis 6 und Abs. 4 ist Abs. 2
  anzuwenden.“ „Die Kosten für Dreistärkengläser (Gleitsicht- und Trifokalgläser) werden nicht übernommen.“
* **§ 137 Abs 3 ASVG:** „Abs. 2 gilt nicht für ständig benötigte Heilbehelfe, die nur einmal oder nur kurzfristig verwendet werden können
  und daher in der Regel mindestens einmal im Monat erneuert werden müssen. 10 vH der Kosten für solche Heilbehelfe sind vom Versicherten
  zu tragen.“
* **§ 137 Abs 5 ASVG:** „höchstens jedoch mit dem 10fachen der Höchstbeitragsgrundlage (§ 108 Abs. 3) festsetzen.“
* **§ 137 Abs 6 ASVG:** „Die Gebrauchsdauer darf für Brillen drei Jahre nicht unterschreiten.“
* **§ 137 Abs 7 ASVG:** „Die Abs. 2, 4 und 5 gelten entsprechend.“
* **§ 154 Abs 1 ASVG:** „kann die Satzung Zuschüsse für die Anschaffung der notwendigen Hilfsmittel sowie für deren Instandsetzung
  vorsehen,“ „höchstens das 25fache der Höchstbeitragsgrundlage (§ 108 Abs. 3) betragen darf.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §137‘: 7 Treffer, ‚ASVG §154‘: 14 Treffer, davon 10 gelesen). VwGH und VfGH nicht
abgefragt.
* **OGH RS0109537** (`ECLI:AT:OGH0002:1998:RS0109537`): »Die Unterscheidung zwischen Heilbehelfen (§ 137 Abs 1 ASVG) und Hilfsmitteln (§ 154 Abs 1 ASVG) ist danach zu treffen, ob der Behelf (im konkreten Anwendungsfall) dem Heilungszweck dient ("Heilbehelf") oder ob er erst nach Abschluss des Heilungsprozesses (als "Hilfsmittel") zum Einsatz kommt.«
* **OGH RS0109536** (`ECLI:AT:OGH0002:1998:RS0109536`): »§ 137 Abs 1 ASVG bietet keine Definition der "Heilbehelfe", sondern begnügt sich mit einer beispielsweisen Aufzählung.«
* **OGH RS0128181** (`ECLI:AT:OGH0002:2012:RS0128181`): »Ein Blutdruckmessgerät, welches die eigentliche Medikation fördern soll, stellt einen Heilbehelf iSd § 137 ASVG dar.«
* **OGH RS0113664** (`ECLI:AT:OGH0002:2000:RS0113664`): »Batterien für Hörgeräte gelten als Betriebsmittel, für die von den Krankenversicherungsträgern keine Kosten zu übernehmen sind.«
* **OGH RS0084075** (`ECLI:AT:OGH0002:1995:RS0084075`): »Hörgeräte sind Hilfsmittel im Sinne des § 154 ASVG.«

## Befunde

* **Selbstbehalt (`asvg_heilbehelf_schwelle`, `asvg_brille_2026`):** Bis zur Schwelle zahlt die Kasse nichts; „höher als“ ist streng.
  2026 sind das 46,20 Euro bei Heilbehelfen und 138,60 Euro bei Brillen und Kontaktlinsen (bei bestimmten Angehörigen wieder 46,20).
* **Gleitsichtgläser (`asvg_gleitsicht_nie`):** Sie werden nicht übernommen, auch nicht für Kinder: Abs 4 nimmt nur Kosten nach Abs 2 und
  2a erster und zweiter Satz und Abs 3 zweiter Satz auf, nicht den dritten Satz des Abs 2a.
* **Reparatur (`asvg_reparatur_wie_abs2`):** Abs 7 verweist nur auf Abs 2, 4 und 5, nicht auf Abs 2a; für die Reparatur einer Brille gilt
  daher die 20-Prozent-Schwelle.

## Annahmen und Lesarten

* Ob ein Behelf notwendig und in einfacher und zweckentsprechender Ausführung ist, ist Bewertung und Eingabe.
* Das 15. Lebensjahr ist am 15. Geburtstag vollendet; ab diesem Tag gilt die Befreiung nach lit a wegen des Alters nicht mehr.
* Die 10-Prozent-Kosten werden kaufmännisch auf Cent gerundet (Abs 2: „gerundet auf Cent“); bei Abs 3 sagt der Text nichts zur Rundung,
  das Modell rundet ebenso.
* Den Höchstbetrag setzt die Satzung; das Modell nimmt ihn als Eingabe und verwirft Werte über dem gesetzlichen Höchstfaktor.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p137/abs5/satz2: Höchstbetrag für den Monatsbedarf: Zeitraum, auf den sich der Satzungsbetrag bezieht; Höhe in der Satzung.
* @nicht-modelliert 10008147/p137/abs6/satz1: Ermächtigung der Krankenordnung; die Untergrenze für Brillen ist in Satz 2 gerechnet.
* @nicht-modelliert 10008147/p137/abs8/satz1: Leihe durch Träger oder Vertragspartner; Organisation und Kann-Leistung ohne Voraussetzung außer der Art des Behelfs.
* @nicht-modelliert 10008147/p137/abs9: Verweis auf die Reisekostenregeln des § 135 Abs 4 und 5; siehe `ASVG/Krankenbehandlung133`.
* @nicht-modelliert 10008147/p154/abs1/satz3: Ermächtigung der Krankenordnung zur Gebrauchsdauer.
* @nicht-modelliert 10008147/p154/abs1/s1: Freiwillige Leistung ohne Anspruch.
* @nicht-modelliert 10008147/p154/abs2: Bedachtnahme auf § 137 Abs 3 bei der Zuschusshöhe; Höhe in der Satzung.
* @nicht-modelliert 10008147/p154/abs3: Verweis auf die Leihe nach § 137 Abs 8.
* @nicht-modelliert 10008147/p154/abs4: Verweis auf die Reisekostenregeln des § 135 Abs 4 und 5.
-/

-- Modultabelle: §§ 137, 154 ASVG (Selbstbehalt, Brillen, Höchstbeträge, Hilfsmittel), OGH RS0109537, RS0109536, RS0128181 | `asvg_heilbehelf_schwelle`, `asvg_brille_2026`, `asvg_gleitsicht_nie`, `asvg_reparatur_wie_abs2`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Heilbehelfe137

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Tägliche Höchstbeitragsgrundlage (§ 108 Abs 3) in Cent; nur für die Jahre, für die sie belegt ist. -/
def hbgTag : Nat → Option Nat
  | 2026 => some Beitragsgrundlage.hbgTag2026
  | 2027 => some Beitragsgrundlage.hbgTag2027
  | _ => none

/-- Ein Anteil in Prozent der Höchstbeitragsgrundlage des Jahres, in Cent. -/
def anteil (prozent jahr : Nat) : Option Nat := (hbgTag jahr).map (fun h => h * prozent / 100)

/-- 10 vH der Kosten, kaufmännisch auf Cent gerundet. -/
def zehnProzent (kosten : Nat) : Nat := (kosten * 10 + 50) / 100

/-- § 137 Abs 1: zu gewähren, wenn der Behelf notwendig ist und die Ausführung einfach und zweckentsprechend; beides Bewertungen.
    @key 10008147/p137/abs1 -/
def gewaehrung (notwendig einfachUndZweckentsprechend : Wertung) : Wertung := und notwendig einfachUndZweckentsprechend

theorem asvg_behelf_beide_noetig (w : Wertung) :
    gewaehrung nein w = nein ∧ gewaehrung w nein = nein ∧ gewaehrung ja ja = ja := by
  cases w <;> decide

/-- Kosten in Cent, aufgeteilt auf Kasse und Versicherte. -/
structure Aufteilung where
  kasse : Nat
  versicherte : Nat
  deriving DecidableEq, Repr

/-- Regel mit Schwelle und Mindesteigenanteil: bis zur Schwelle trägt man alles, darüber 10 vH, mindestens den Mindestanteil. -/
def mitSchwelle (schwelle mindest kosten : Nat) : Aufteilung :=
  if kosten ≤ schwelle then ⟨0, kosten⟩
  else ⟨kosten - max (zehnProzent kosten) mindest, max (zehnProzent kosten) mindest⟩

/-- § 137 Abs 2: Heilbehelfe.
    @key 10008147/p137/abs2/satz1
    @key 10008147/p137/abs2/satz2 -/
def heilbehelf (jahr kosten : Nat) : Option Aufteilung := (anteil 20 jahr).map (fun a => mitSchwelle a a kosten)

theorem asvg_heilbehelf_schwelle :
    heilbehelf 2026 4620 = some ⟨0, 4620⟩ ∧ heilbehelf 2026 4621 = some ⟨1, 4620⟩ ∧
    heilbehelf 2026 100000 = some ⟨90000, 10000⟩ ∧ heilbehelf 2025 100000 = none := by
  decide

/-- § 137 Abs 2a Satz 1 und 2: Brillen und Kontaktlinsen. `angehoerigeZ2bis6Abs4`: Leistung für Angehörige nach § 123 Abs 2 Z 2 bis 6
    und Abs 4; dann gilt Abs 2 (Schwelle und Mindestanteil 20 vH), sonst 60 vH.
    @key 10008147/p137/abs2a/satz1
    @key 10008147/p137/abs2a/satz2 -/
def brille (angehoerigeZ2bis6Abs4 : Bool) (jahr kosten : Nat) : Option Aufteilung :=
  if angehoerigeZ2bis6Abs4 then heilbehelf jahr kosten else (anteil 60 jahr).map (fun a => mitSchwelle a a kosten)

theorem asvg_brille_2026 :
    brille false 2026 13860 = some ⟨0, 13860⟩ ∧ brille false 2026 13861 = some ⟨1, 13860⟩ ∧
    brille true 2026 13860 = some ⟨9240, 4620⟩ ∧ brille false 2027 14820 = some ⟨0, 14820⟩ := by
  decide

/-- § 137 Abs 2a Satz 3: Dreistärkengläser (Gleitsicht- und Trifokalgläser) werden nicht übernommen; alle anderen Gläser folgen
    der Brillenregel.
    @key 10008147/p137/abs2a/satz3 -/
def glaeser (dreistaerken angehoerigeZ2bis6Abs4 : Bool) (jahr kosten : Nat) : Option Aufteilung :=
  if dreistaerken then some ⟨0, kosten⟩ else brille angehoerigeZ2bis6Abs4 jahr kosten

theorem asvg_gleitsicht_nie (a : Bool) (jahr kosten : Nat) : (glaeser true a jahr kosten).map (·.kasse) = some 0 := rfl

/-- § 137 Abs 3: ständig benötigte Heilbehelfe, die nur einmal oder kurzfristig verwendet werden können: 10 vH, ohne Schwelle und
    ohne Mindestanteil.
    @key 10008147/p137/abs3/satz1
    @key 10008147/p137/abs3/satz2 -/
def dauerbedarf (kosten : Nat) : Aufteilung := ⟨kosten - zehnProzent kosten, zehnProzent kosten⟩

theorem asvg_dauerbedarf_ohne_mindestbetrag :
    dauerbedarf 1000 = ⟨900, 100⟩ ∧ dauerbedarf 100000 = ⟨90000, 10000⟩ := by decide

/-- § 137 Abs 4: Die Kasse übernimmt auch den Kostenanteil, wenn die Person unter 15 ist, Anspruch auf die erhöhte Familienbeihilfe
    besteht (ohne Altersgrenze) oder der Versicherte besonders sozial schutzbedürftig ist (§ 136 Abs 5).
    @key 10008147/p137/abs4/satz1
    @key 10008147/p137/abs4/lita
    @key 10008147/p137/abs4/litb -/
def befreit (geburtstag tag : Datum) (erhoehteFamilienbeihilfe sozialSchutzbeduerftig : Bool) : Bool :=
  tag.lt (geburtstag.plusJahre 15) || erhoehteFamilienbeihilfe || sozialSchutzbeduerftig

theorem asvg_befreiung_bis_zum_15_geburtstag :
    befreit ⟨2012, 3, 4⟩ ⟨2027, 3, 3⟩ false false = true ∧ befreit ⟨2012, 3, 4⟩ ⟨2027, 3, 4⟩ false false = false ∧
    befreit ⟨1970, 1, 1⟩ ⟨2026, 1, 1⟩ true false = true ∧ befreit ⟨1970, 1, 1⟩ ⟨2026, 1, 1⟩ false true = true := by decide

/-- § 137 Abs 5 Satz 1 (und § 154 Abs 1 Satz 2): Ein Satzungshöchstbetrag ist zulässig, wenn er das Vielfache der
    Höchstbeitragsgrundlage nicht übersteigt. -/
def hoechstbetragZulaessig (faktor jahr satzungsBetrag : Nat) : Option Bool :=
  (hbgTag jahr).map (fun h => decide (satzungsBetrag ≤ faktor * h))

/-- § 137 Abs 5 Satz 1: Das Zehnfache; die Kasse zahlt nie mehr als den Höchstbetrag. Unzulässiger Höchstbetrag: keine Antwort.
    @key 10008147/p137/abs5/satz1 -/
def kassenanteil (jahr satzungsBetrag : Nat) (a : Aufteilung) : Option Nat :=
  match hoechstbetragZulaessig 10 jahr satzungsBetrag with
  | some true => some (min a.kasse satzungsBetrag)
  | _ => none

theorem asvg_hoechstbetrag_deckelt :
    kassenanteil 2026 231000 ⟨300000, 5000⟩ = some 231000 ∧ kassenanteil 2026 231001 ⟨300000, 5000⟩ = none ∧
    kassenanteil 2026 100000 ⟨90000, 10000⟩ = some 90000 := by decide

/-- § 137 Abs 6 Satz 2: Die Krankenordnung darf für Brillen keine Gebrauchsdauer unter drei Jahren festsetzen.
    @key 10008147/p137/abs6/satz2 -/
def gebrauchsdauerZulaessig (brillen : Bool) (monate : Nat) : Bool := !brillen || decide (36 ≤ monate)

theorem asvg_brille_drei_jahre :
    gebrauchsdauerZulaessig true 35 = false ∧ gebrauchsdauerZulaessig true 36 = true ∧
    gebrauchsdauerZulaessig false 12 = true := by decide

/-- § 137 Abs 7 Satz 1 und 2: Instandsetzung, wenn zweckentsprechend; Abs 2 gilt entsprechend (nicht Abs 2a, auch nicht für Brillen).
    `none`: Jahr nicht belegt oder Zweckentsprechung offen; bei `nein` trägt man alles.
    @key 10008147/p137/abs7/satz1
    @key 10008147/p137/abs7/satz2 -/
def instandsetzung (zweckentsprechend : Wertung) (jahr kosten : Nat) : Option Aufteilung :=
  match zweckentsprechend with
  | ja => heilbehelf jahr kosten
  | nein => some ⟨0, kosten⟩
  | offen => none

theorem asvg_reparatur_wie_abs2 (kosten : Nat) :
    instandsetzung ja 2026 kosten = heilbehelf 2026 kosten ∧ instandsetzung offen 2026 kosten = none := ⟨rfl, rfl⟩

/-- § 137 Abs 8 Satz 2: Für Leihgebühren, die nicht über Träger oder Vertragspartner angefallen sind, kann Kostenersatz bis zum
    Vertragstarif geleistet werden; Abs 2 gilt nicht. Der Betrag ist eine Obergrenze, kein Anspruch.
    @key 10008147/p137/abs8/satz2 -/
def leihersatzHoechstens (leihgebuehr vertragstarif : Nat) : Nat := min leihgebuehr vertragstarif

theorem asvg_leihersatz_hoechstens_tarif : leihersatzHoechstens 5000 3000 = 3000 ∧ leihersatzHoechstens 2000 3000 = 2000 := by decide

/-! ## § 154: Hilfsmittel -/

/-- § 154 Abs 1 Satz 1: Zuschüsse nur, wenn eine wesentliche Beeinträchtigung vorliegt, die Satzung sie vorsieht und kein Anspruch aus
    der Unfallversicherung, der medizinischen Rehabilitation oder einem der genannten Versorgungsgesetze besteht. Auch dann ‚kann‘ die
    Satzung zuschießen: höchstens `offen`, nie `ja`.
    @key 10008147/p154/abs1/satz1 -/
def zuschussMoeglich (wesentlichBeeintraechtigt : Wertung) (satzungSiehtVor anderweitigerAnspruch : Bool) : Wertung :=
  if wesentlichBeeintraechtigt = nein || !satzungSiehtVor || anderweitigerAnspruch then nein else offen

theorem asvg_hilfsmittel_nie_ja (w : Wertung) (s a : Bool) : zuschussMoeglich w s a ≠ ja := by
  cases w <;> cases s <;> cases a <;> decide

theorem asvg_hilfsmittel_ausschluss (w : Wertung) (s : Bool) : zuschussMoeglich w s true = nein := by
  cases w <;> cases s <;> decide

/-- § 154 Abs 1 Satz 4 und lit a und b: Hilfsmittel sind Gegenstände, die die Funktion fehlender oder unzulänglicher Körperteile
    übernehmen oder die Beeinträchtigung mildern oder beseitigen.
    @key 10008147/p154/abs1/satz4
    @key 10008147/p154/abs1/lita
    @key 10008147/p154/abs1/litb -/
def istHilfsmittel (ersetztKoerperteil mildertBeeintraechtigung : Wertung) : Wertung := oder ersetztKoerperteil mildertBeeintraechtigung

theorem asvg_hilfsmittel_zwei_wege :
    istHilfsmittel ja nein = ja ∧ istHilfsmittel nein ja = ja ∧ istHilfsmittel nein nein = nein := by decide

/-- § 154 Abs 1 Satz 2: Der Höchstfaktor ist 25 bei Hilfsmitteln, die fehlende Körperteile ersetzen, und bei Krankenfahrstühlen, sonst
    der Faktor 10 des § 137 Abs 5 (‚sinngemäß‘). Abs 2, 4 und 5 des § 137 sind zu beachten.
    @key 10008147/p154/abs1/satz2 -/
def hoechstfaktor (ersetztKoerperteil krankenfahrstuhl : Bool) : Nat := if ersetztKoerperteil || krankenfahrstuhl then 25 else 10

theorem asvg_fahrstuhl_25_fach :
    hoechstbetragZulaessig (hoechstfaktor false true) 2026 577500 = some true ∧
    hoechstbetragZulaessig (hoechstfaktor false false) 2026 577500 = some false ∧
    hoechstfaktor true false = 25 := by decide

/-- Grenzfälle: Rundung der zehn Prozent, Gläser ohne Dreistärken je nach Personenkreis, unzweckmäßige Instandsetzung, Zuschuss und
    Höchstfaktoren. -/
theorem asvg_behelf_grenzfaelle :
    zehnProzent 105 = 11 ∧ zehnProzent 104 = 10 ∧
    glaeser false false 2026 50000 = brille false 2026 50000 ∧ glaeser false true 2026 50000 = brille true 2026 50000 ∧
    instandsetzung nein 2026 5000 = some ⟨0, 5000⟩ ∧
    zuschussMoeglich ja true false = offen ∧ zuschussMoeglich offen true false = offen ∧ zuschussMoeglich nein true false = nein ∧
    zuschussMoeglich ja false false = nein ∧ zuschussMoeglich ja true true = nein ∧
    hoechstfaktor false false = 10 ∧ hoechstfaktor true false = 25 ∧ hoechstfaktor false true = 25 := by
  decide

end AustrianLawLean.ASVG.Heilbehelfe137
