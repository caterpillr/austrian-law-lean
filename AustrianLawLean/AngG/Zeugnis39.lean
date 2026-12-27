import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.DienstvertragPflichten

/-!
# Zeugnis und Unabdingbarkeit (§§ 39, 40 AngG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AngG (Gesetzesnummer `10008069`): Art. 1 § 39 (`NOR12092408`), Art. 1 § 40 (`NOR12092409`) seit 1. Jänner 1994.

Zitate:
* **§ 39 Abs 1 AngG:** „bei Beendigung des Dienstverhältnisses dem Angestellten auf Verlangen ein schriftliches Zeugnis über die Dauer und die Art der Dienstleistung auszustellen.“ „durch die dem Angestellten die Erlangung einer neuen Stelle erschwert wird, sind unzulässig.“
* **§ 39 Abs 2 AngG:** „so ist ihm ein solches auf seine Kosten auszustellen.“
* **§ 39 Abs 3 AngG:** „sind ihm auf Verlangen jederzeit auszufolgen.“
* **§ 40 AngG:** „können durch den Dienstvertrag weder aufgehoben noch beschränkt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 39 entspricht § 1163 ABGB; die Rechnung wird von dort übernommen (`ABGB.DienstvertragPflichten`).

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz, je die ersten zehn Treffer der Normsuche, gelesen sind die Rechtssätze dieser Seite: `AngG §39` (21 Treffer), `§40` (36). Suchworte ‚Dienstzeugnis Code‘ und ‚Dienstzeugnis Verjährung‘: je 0 Treffer; zu Zeugniscodes und Verjährung des Anspruchs wird nichts beantwortet.

* **RS0030868** (`ECLI:AT:OGH0002:1954:RS0030868`): Das Zeugnis hat Dauer und Art der Dienstleistung anzugeben; häufigere und längere Krankheiten dürfen nicht aufgenommen werden.
* **RS0127333** (`ECLI:AT:OGH0002:2011:RS0127333`): Anzuführen ist das Datum des tatsächlichen Ausstellungstages; Vor- und Rückdatierungen sind grundsätzlich unzulässig.
* **RS0111190** (`ECLI:AT:OGH0002:1998:RS0111190`): Hauptfunktion des Zeugnisses ist die Bewerbungsunterlage.
* **RS0114814** (`ECLI:AT:OGH0002:2001:RS0114814`): Der Anspruch geht auf Ausstellung in natura und wird nach § 354 EO vollstreckt.
* **RS0123204** (`ECLI:AT:OGH0002:2008:RS0123204`): Für informelle Auskünfte an neue Arbeitgeber sind § 39 AngG und § 1163 ABGB nicht unmittelbar heranzuziehen.
* **RS0029931** (`ECLI:AT:OGH0002:1970:RS0029931`): Die in § 40 genannten Rechte können weder durch Dienstvertrag noch durch Kollektivvertrag beschränkt werden.
* **RS0029958** (`ECLI:AT:OGH0002:1990:RS0029958`): Ein Verzicht auf unabdingbare Ansprüche ist während des Dienstverhältnisses unwirksam, ein Vergleich über strittige Ansprüche möglich; `stehtEntgegen` rechnet nur den Dienstvertrag.

## Befunde

* **Befund:** Das Zeugnis gibt es auf Verlangen; während des Dienstverhältnisses auf Kosten der angestellten Person, bei Beendigung sagt § 39 nichts zu den Kosten (`angg_zeugnis`).
* **Befund:** § 40 nennt die §§ 7, 11 und 13 nicht; der Dienstvertrag kann sie, soweit sonst nichts entgegensteht, anders regeln (`angg_vierzig`).

**Annahmen:** § 40 nennt noch §§ 17a und 35. § 17a (Urlaubsentgelt) wurde durch Art. VIII Abs 1 Z 1 des Urlaubsgesetzes (BGBl. 390/1976) aufgehoben; zu § 35 und zu dem ebenfalls fehlenden § 33 war im RIS keine Fassung und kein Grund zu finden. Ob die Nennung in § 40 ein Redaktionsversehen ist, lässt sich ohne die authentische Kundmachung nicht sagen. Ist ein Paragraf nur in einzelnen Absätzen genannt und nach dem ganzen Paragrafen gefragt (`abs = 0`), antwortet `stehtEntgegen` `offen`, sofern die Vereinbarung nicht günstiger ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39, 40 AngG: Dienstzeugnis, was der Vertrag nicht verschlechtern kann | `angg_zeugnis`, `angg_vierzig`

namespace AustrianLawLean.AngG.Zeugnis39

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.DienstvertragPflichten

/-- § 39 Abs 1 Satz 1 und Abs 2: Zeugnis auf Verlangen; Kosten während des Dienstverhältnisses beim Angestellten.
    @key art1p39/abs1/satz1
    @key art1p39/abs2 -/
def zeugnis39 (verlangt : Bool) (z : Zeugnisverlangen) : Option Kostentragung := zeugnis1163 verlangt z

/-- § 39 Abs 1 Satz 2: Eine Eintragung, die die neue Stelle erschwert, ist unzulässig (Wertung).
    @key art1p39/abs1/satz2 -/
def eintragung39 (erschwert : Wertung) : Wertung := eintragungZulaessig erschwert

/-- § 39 Abs 3: Verwahrte Zeugnisse sind auf Verlangen auszufolgen.
    @key art1p39/abs3 -/
def ausfolgung39 (verlangt inVerwahrung : Bool) : Bool := ausfolgung1163 verlangt inVerwahrung

theorem angg_zeugnis :
    zeugnis39 true .beiBeendigung = some .nichtGeregelt ∧ zeugnis39 true .waehrendDauer = some .dienstnehmer ∧
    zeugnis39 false .beiBeendigung = none ∧ eintragung39 .ja = .nein ∧ eintragung39 .nein = .ja ∧ eintragung39 .offen = .offen ∧
    ausfolgung39 true true = true ∧ ausfolgung39 true false = false := by decide

/-- § 40: Ist der genannte Paragraf (bei `abs = 0` der ganze, sonst der Absatz) in der Liste? §§ 10 Abs 5 („letzter Absatz“), 6 Abs 3, 14 Abs 2, 19 Abs 2, 20 Abs 2 bis 5, 30 Abs 2 bis 4 und 31 Abs 1 sind nur in diesem Absatz genannt.
    @key art1p40/t1 -/
def inVierzig (paragraf abs : Nat) : Bool :=
  [8, 9, 12, 15, 16, 17, 18, 21, 22, 23, 24, 29, 34, 35, 37, 38, 39].contains paragraf
    || (paragraf == 6 && abs == 3) || (paragraf == 10 && abs == 5) || (paragraf == 14 && abs == 2)
    || (paragraf == 19 && abs == 2) || (paragraf == 20 && 2 ≤ abs && abs ≤ 5)
    || (paragraf == 30 && 2 ≤ abs && abs ≤ 4) || (paragraf == 31 && abs == 1)

/-- § 40: die ganz genannten Paragrafen. -/
theorem angg_vierzig_liste :
    (List.range 45).filter (fun p => inVierzig p 0) = [8, 9, 12, 15, 16, 17, 18, 21, 22, 23, 24, 29, 34, 35, 37, 38, 39] ∧
    inVierzig 20 2 = true ∧ inVierzig 30 2 = true := by decide

/-- § 40: Steht § 40 einer Vereinbarung entgegen, die die Bestimmung für den Angestellten ungünstiger macht (`guenstiger = nein`)? Günstigere sind erlaubt.
    Ob andere Regeln entgegenstehen, sagt diese Funktion nicht. -/
def stehtEntgegen (paragraf abs : Nat) (guenstiger : Wertung) : Wertung :=
  if inVierzig paragraf abs then Wertung.nicht guenstiger
  else if abs == 0 && [6, 10, 14, 19, 20, 30, 31].contains paragraf then (if guenstiger = .ja then .nein else .offen)
  else .nein

theorem angg_vierzig :
    inVierzig 8 1 = true ∧ inVierzig 6 3 = true ∧ inVierzig 6 1 = false ∧ inVierzig 10 5 = true ∧ inVierzig 10 3 = false ∧
    inVierzig 14 2 = true ∧ inVierzig 14 1 = false ∧ inVierzig 19 2 = true ∧ inVierzig 19 1 = false ∧
    inVierzig 20 1 = false ∧ inVierzig 20 5 = true ∧ inVierzig 7 1 = false ∧ inVierzig 11 3 = false ∧ inVierzig 13 1 = false ∧
    inVierzig 30 1 = false ∧ inVierzig 30 4 = true ∧ inVierzig 31 3 = false ∧ inVierzig 16 0 = true ∧
    stehtEntgegen 16 0 .nein = .ja ∧ stehtEntgegen 16 0 .ja = .nein ∧ stehtEntgegen 11 1 .nein = .nein ∧ stehtEntgegen 7 0 .nein = .nein ∧
    stehtEntgegen 6 0 .nein = .offen ∧ stehtEntgegen 10 0 .offen = .offen ∧ stehtEntgegen 14 0 .nein = .offen ∧ stehtEntgegen 19 0 .nein = .offen ∧
    stehtEntgegen 20 0 .nein = .offen ∧ stehtEntgegen 30 0 .nein = .offen ∧ stehtEntgegen 31 0 .nein = .offen ∧ stehtEntgegen 31 0 .ja = .nein := by
  decide

end AustrianLawLean.AngG.Zeugnis39
