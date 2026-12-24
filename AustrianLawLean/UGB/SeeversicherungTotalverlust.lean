import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.SeeversicherungEntschaedigung
import AustrianLawLean.UGB.SeeversicherungAbrechnung
import AustrianLawLean.UGB.SeeversicherungWert

/-!
# Seeversicherung: Totalverlust und seine Entschädigung (§§ 854 bis 860 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 854 (`NOR12022391`), § 855 (`NOR12022392`), § 856 (`NOR12022393`), § 857 (`NOR12022394`), § 858 (`NOR12022395`), § 859 (`NOR12022396`), § 860 (`NOR12022397`).

Weiter zitiert: § 541 (`NOR12022072`), § 658 (`NOR12022193`), § 800 (`NOR12022337`), § 786 (`NOR12022323`), § 843 (`NOR12022380`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Fünfter Titel ‚Umfang des Schadens‘. Laut RIS in Kraft seit 1. März 1939 (§ 860 seit 1. Jänner 1940); je eine gespeicherte Fassung. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG).

Die Bodmerei (§§ 679 bis 699) ist außer Kraft seit Ablauf des 31. Dezember 2006; der Verweis läuft insoweit leer, eine eigene Fehlerseite wird dazu nicht geführt.

Fälle zu § 860 vor 1940 beantwortet das Modul nicht, weil die ältere Fassung nicht gelesen ist. Die Abzüge nach § 800 und die Grenze nach § 786 werden mit den vorhandenen Funktionen gerechnet. Das Verhältnis bei Unterversicherung rechnet für das Gerettete die Funktion zu § 843 (`SeeversicherungAbrechnung.anteil843`), weil das Gerettete den Versicherungswert übersteigen kann und dann nicht bei ihm endet.

Zitate:
* **§ 854 UGB:**
  * § 854 Satz 1: „Ein Totalverlust des Schiffes oder der Güter liegt vor, wenn das Schiff oder die Güter zugrunde gegangen oder dem Versicherten ohne Aussicht auf Wiedererlangung entzogen sind, namentlich wenn sie unrettbar gesunken oder in ihrer ursprünglichen Beschaffenheit zerstört oder für gute Prise erklärt sind.“
  * § 854 Satz 2: „Ein Totalverlust des Schiffes wird dadurch nicht ausgeschlossen, daß einzelne Teile des Wrackes oder des Inventars gerettet sind.“
* **§ 855 UGB:**
  * § 855: „Ein Totalverlust in Ansehung der Fracht liegt vor, wenn die ganze Fracht verlorengegangen ist.“
* **§ 856 UGB:**
  * § 856: „Ein Totalverlust in Ansehung des imaginären Gewinns oder in Ansehung der Provision, welche von der Ankunft der Güter am Bestimmungsort erwartet werden, liegt vor, wenn die Güter den Bestimmungsort nicht erreicht haben.“
* **§ 857 UGB:**
  * § 857: „Ein Totalverlust in Ansehung der Bodmerei- und Havereigelder liegt vor, wenn die Gegenstände, welche verbodmet oder für welche die Havereigelder vorgeschossen oder verausgabt sind, entweder von einem Totalverlust oder dergestalt von anderen Unfällen betroffen sind, daß infolge der dadurch herbeigeführten Beschädigungen, Verbodmungen oder sonstigen Belastungen zur Deckung jener Gelder nichts übriggeblieben ist.“
* **§ 858 UGB:**
  * § 858: „Im Falle des Totalverlustes hat der Versicherer die Versicherungssumme zum vollen Betrage zu zahlen, jedoch unbeschadet der nach § 800 etwa zu machenden Abzüge.“
* **§ 859 UGB:**
  * § 859 Abs 1 Satz 1: „Ist im Falle des Totalverlustes vor der Zahlung der Versicherungssumme etwas gerettet, so kommt der Erlös des Geretteten von der Versicherungssumme in Abzug.“
  * § 859 Abs 1 Satz 2: „War nicht zum vollen Werte versichert, so wird nur ein verhältnismäßiger Teil des Geretteten von der Versicherungssumme abgezogen.“
  * § 859 Abs 2: „Mit der Zahlung der Versicherungssumme gehen die Rechte des Versicherten an der versicherten Sache auf den Versicherer über.“
  * § 859 Abs 3 Satz 1: „Erfolgt erst nach der Zahlung der Versicherungssumme eine vollständige oder teilweise Rettung, so hat auf das nachträglich Gerettete nur der Versicherer Anspruch.“
  * § 859 Abs 3 Satz 2: „War nicht zum vollen Werte versichert, so gebührt dem Versicherer nur ein verhältnismäßiger Teil des Geretteten.“
* **§ 860 UGB:**
  * § 860: „Sind bei einem Totalverlust in Ansehung des imaginären Gewinns (§ 856) die Güter während der Reise so günstig verkauft, daß der Reinerlös mehr beträgt als der Versicherungswert der Güter, oder ist für die Güter, wenn sie in Fällen der großen Haverei aufgeopfert worden sind oder wenn dafür nach Maßgabe der §§ 541, 658 Ersatz geleistet werden muß, mehr als jener Wert vergütet, so kommt von der Versicherungssumme des imaginären Gewinns der Überschuß in Abzug.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS, Justiz, Rechtssätze): ‚UGB §N‘ und ‚HGB §N‘ je für die §§ 850 bis 884: keine Treffer. Wortsuchen in Justiz, VwGH und VfGH, je in Rechtssätzen und Entscheidungstexten (Trefferzahlen Justiz, Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 und 2, ‚Transportversicherung‘ 33 und 120, ‚Totalverlust‘ 9 und 159, ‚Abandon‘ 4 und 2, ‚Strandung‘ 0 und 6, ‚Verschollenheit‘ 6 und 32, ‚Teilschaden‘ 9 und 91, ‚Seeschiff UND Versicherer‘ 0 und 1; VwGH: ‚Totalverlust‘ 2 und 45, ‚Transportversicherung‘ 0 und 12, ‚Verschollenheit‘ 1 und 1, ‚Teilschaden‘ 0 und 1, sonst 0; VfGH: ‚Totalverlust‘ 0 und 4, ‚Transportversicherung‘ 0 und 2, ‚Verschollenheit‘ 1 und 4, sonst 0. Gelesen wurden nur die unten genannten Fundstellen, die übrigen Treffer nicht. Zu den §§ 850 bis 884 wurde darin keine Entscheidung gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 859 Abs 1 und 3 unterscheiden ‚vor‘ und ‚nach‘ der Zahlung; liegt beides am selben Tag, entscheidet die Eingabe, ob die Rettung vor der Zahlung lag.
* § 860 nennt als Anlässe den günstigen Verkauf, die Vergütung aus der großen Haverei und den Ersatz nach §§ 541, 658; dass dabei die Versicherungssumme des Gewinns nie unter null sinkt, folgt aus der Rechnung in Cent.
* § 858 sagt nicht, ob bei Unterversicherung der ersparte Betrag voll von der Summe abgeht (‚unbeschadet der nach § 800 etwa zu machenden Abzüge‘) oder nur anteilig, weil § 800 für den ersparten Teil keinen Ersatz leistet und dieser Teil nur anteilig ersetzt worden wäre (so rechnet § 881). `zahlung858Cent` gibt beide Beträge als Spanne; bei voller Versicherung fallen sie zusammen.

## Befunde

* **Befund:** Ein Totalverlust (alles weg) liegt vor, wenn Schiff oder Güter untergegangen oder ohne Aussicht entzogen sind, etwa für ‚gute Prise‘ erklärt (ein Prisengericht spricht die Sache als Beute zu). Gerettete Wrackteile ändern beim Schiff nichts (`totalverlust_854`). Bei Bodmerei- und Havereigeldern (Darlehen auf Schiff oder Ladung, Vorschüsse für gemeinsame Schäden) auch dann, wenn nichts mehr zur Deckung übrig ist (`totalverlust_857`).
* **Befund:** Gezahlt wird die volle Versicherungssumme, weniger ersparte Kosten; bei zu niedriger Versicherung ist offen, ob die Ersparnis ganz oder anteilig abgeht (`zahlung_858`). Der Erlös aus Gerettetem wird vor der Zahlung abgezogen, danach steht er dem Versicherer zu, auch wenn er höher als der Versicherungswert ist, bei zu niedriger Versicherung nur anteilig (`rettung_859`, `nachtraegliche_rettung_859`, `zahlung_858_deckel`).
* **Befund:** Beim erhofften Gewinn aus der Ankunft (‚imaginärer Gewinn‘) wird abgezogen, was die Güter über ihren Versicherungswert eingebracht haben (`ueberschuss_860`).

## Nicht modelliert

* Die Berechnung des Versicherungswerts der Güter und Schiffe (§§ 795 ff).
* Die Höhe des Ersatzes nach §§ 541, 658 und der Vergütung aus der großen Haverei.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 854 bis 860 UGB (Seeversicherung: Totalverlust, volle Summe, Gerettetes, Überschuss beim imaginären Gewinn) | `totalverlust_854`, `zahlung_858_deckel`, `rettung_859`, `ueberschuss_860`

namespace AustrianLawLean.UGB.SeeversicherungTotalverlust

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SeeversicherungEntschaedigung (entschaedigung wirksameSumme Spanne)
open AustrianLawLean.UGB.SeeversicherungAbrechnung (anteil843)
open AustrianLawLean.UGB.SeeversicherungWert (Deckung800 ersatzOhneErsparnisCent)

/-! ## Wann ein Totalverlust vorliegt (§§ 854 bis 857) -/

/-- Die Tatsachen zum Totalverlust von Schiff oder Gütern (§ 854). -/
structure Lage854 where
  zugrundeGegangen : Wertung
  /-- Dem Versicherten ohne Aussicht auf Wiedererlangung entzogen. -/
  ohneAussichtEntzogen : Wertung
  unrettbarGesunken : Wertung
  urspruenglicheBeschaffenheitZerstoert : Wertung
  fuerGutePriseErklaert : Wertung
  deriving DecidableEq, Repr

/-- § 854 Satz 1 und 2: Totalverlust von Schiff oder Gütern (‚zugrunde gegangen oder … entzogen‘, namentlich unrettbar gesunken, zerstört oder für gute Prise erklärt, also von einem Prisengericht als Beute zugesprochen). Satz 2: Beim Schiff schließen gerettete Teile von Wrack oder Inventar ihn nicht aus. Für gerettete Teile bei Gütern sagt der Satz nichts (‚offen‘).

@key 10001702/p854/t1/satz1
@key 10001702/p854/t1/satz2 -/
def totalverlust854 (istSchiff teileGerettet : Bool) (l : Lage854) : Wertung :=
  if teileGerettet && !istSchiff then .offen
  else Wertung.oder l.zugrundeGegangen (Wertung.oder l.ohneAussichtEntzogen (Wertung.oder l.unrettbarGesunken
    (Wertung.oder l.urspruenglicheBeschaffenheitZerstoert l.fuerGutePriseErklaert)))

/-- § 855: Totalverlust der Fracht, wenn die ganze Fracht verloren ist. ‚offen‘: keine Fracht, die verloren sein könnte.

@key 10001702/p855/t1 -/
def totalverlustFracht855 (frachtCent verlorenCent : Nat) : Wertung :=
  if frachtCent = 0 then .offen else Wertung.ofBool (decide (frachtCent ≤ verlorenCent))

/-- § 856: Totalverlust beim imaginären Gewinn (erhoffter Gewinn aus der Ankunft) oder bei der Provision, die von der Ankunft der Güter erwartet werden, wenn die Güter den Bestimmungsort nicht erreicht haben. ‚offen‘: nicht von der Ankunft erwartet.

@key 10001702/p856/t1 -/
def totalverlustGewinn856 (vonAnkunftErwartet : Bool) (gueterErreichtBestimmungsort : Wertung) : Wertung :=
  if vonAnkunftErwartet then gueterErreichtBestimmungsort.nicht else .offen

/-- § 857: Totalverlust bei Bodmereigeldern (Darlehen auf Schiff oder Ladung, § 679 aufgehoben) und Havereigeldern (für Haverei vorgeschossenes Geld): Die Sicherheiten sind total verloren, oder sie sind durch andere Unfälle so betroffen, dass durch Beschädigungen, Verbodmungen oder sonstige Belastungen zur Deckung nichts übrig ist. `uebrigCent := none`: unbekannt.

@key 10001702/p857/t1 -/
def totalverlustBodmerei857 (totalverlustDerSicherheiten andereUnfaelle : Wertung) (belastungenInfolgeDerUnfaelle : Wertung)
    (uebrigCent : Option Nat) : Wertung :=
  Wertung.oder totalverlustDerSicherheiten
    (Wertung.und andereUnfaelle (Wertung.und belastungenInfolgeDerUnfaelle
      (match uebrigCent with
        | some u => Wertung.ofBool (u == 0)
        | none => .offen)))

/-! ## Zahlung beim Totalverlust (§§ 858 bis 860) -/

/-- § 800, § 858: Was wegen ersparter Kosten abzuziehen ist, mit der Funktion zu § 800. -/
def abzug800Cent (deckung : Deckung800) (mitversicherteKostenCent erspartCent : Nat) : Nat :=
  match ersatzOhneErsparnisCent deckung mitversicherteKostenCent erspartCent with
  | some rest => mitversicherteKostenCent - rest
  | none => 0

/-- § 858: Beim Totalverlust zahlt der Versicherer die Versicherungssumme zum vollen Betrag (nie mehr als den Versicherungswert, § 786), abzüglich der Abzüge nach § 800. Bei voller Versicherung ist das eine Zahl. Bei Unterversicherung mit Ersparnis ist es eine Spanne (Wortlautfrage): unten die Summe weniger die ganze Ersparnis, oben nur der anteilige Abzug (Anteil am Wert weniger Ersparnis, aufgerundet, wie bei § 881).

@key 10001702/p858/t1 -/
def zahlung858Cent (summeCent wertCent : Nat) (deckung : Deckung800) (mitversicherteKostenCent erspartCent : Nat) : Spanne :=
  let abzug := abzug800Cent deckung mitversicherteKostenCent erspartCent
  ⟨wirksameSumme summeCent wertCent - abzug, (entschaedigung summeCent wertCent (wertCent - abzug)).obereCent⟩

/-- Der auf den Versicherer entfallende Teil des Geretteten: bei voller Versicherung alles, auch wenn es den Versicherungswert übersteigt, bei Unterversicherung nur verhältnismäßig (Summe zu Wert), mit Rundungsspanne. -/
def anteil859Cent (summeCent wertCent erloesCent : Nat) : Spanne := anteil843 summeCent wertCent erloesCent

/-- § 859 Abs 1: Ist vor der Zahlung etwas gerettet, wird der Erlös von der Versicherungssumme (nach § 858, samt Abzügen nach § 800) abgezogen, bei Unterversicherung nur verhältnismäßig (Satz 2); nie unter null. `vorDerZahlung = .nein`: nachträgliche Rettung, dann volle Zahlung (Abs 3 regelt den Anspruch). ‚none‘: offen, ob vor der Zahlung, und das Ergebnis hängt davon ab.

@key 10001702/p859/abs1/satz1
@key 10001702/p859/abs1/satz2 -/
def zahlung859 (summeCent wertCent : Nat) (deckung : Deckung800) (mitversicherteKostenCent erspartCent erloesCent : Nat)
    (vorDerZahlung : Wertung) : Option Spanne :=
  let voll := zahlung858Cent summeCent wertCent deckung mitversicherteKostenCent erspartCent
  let a := anteil859Cent summeCent wertCent erloesCent
  let gekuerzt : Spanne := ⟨voll.untereCent - a.obereCent, voll.obereCent - a.untereCent⟩
  match vorDerZahlung with
  | .ja => some gekuerzt
  | .nein => some voll
  | .offen => if gekuerzt = voll then some gekuerzt else none

/-- § 859 Abs 3: Wird erst nach der Zahlung gerettet, hat nur der Versicherer Anspruch auf das Gerettete, bei Unterversicherung nur auf den verhältnismäßigen Teil. ‚none‘: offen, ob nach der Zahlung.

@key 10001702/p859/abs3/satz1
@key 10001702/p859/abs3/satz2 -/
def anspruchNachZahlung859 (summeCent wertCent erloesCent : Nat) (vorDerZahlung : Wertung) : Option Spanne :=
  match vorDerZahlung with
  | .nein => some (anteil859Cent summeCent wertCent erloesCent)
  | .ja => some ⟨0, 0⟩
  | .offen => none

/-- § 859 Abs 2: Mit der Zahlung der Versicherungssumme gehen die Rechte des Versicherten an der versicherten Sache auf den Versicherer über. ‚offen‘: vor der Zahlung oder ohne Totalverlust sagt der Absatz nichts.

@key 10001702/p859/abs2 -/
def uebergang859 (totalverlust versicherungssummeGezahlt : Wertung) : Wertung :=
  if Wertung.und totalverlust versicherungssummeGezahlt = .ja then .ja else .offen

/-- Weshalb der Erlös oder die Vergütung der Güter den Versicherungswert übersteigen kann (§ 860). -/
inductive Anlass860 where
  /-- Während der Reise günstig verkauft. -/
  | guenstigVerkauft
  /-- In der großen Haverei aufgeopfert und vergütet. -/
  | grosseHaverei
  /-- Ersatz nach den §§ 541, 658. -/
  | ersatzNach541und658
  | sonstiger
  deriving DecidableEq, Repr

/-- § 860 gilt in der gelesenen Fassung seit 1. Jänner 1940. -/
def ab860 (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨1940, 1, 1⟩

/-- § 860: Der Überschuss des Reinerlöses oder der Vergütung über den Versicherungswert der Güter; nie negativ. ‚none‘: der Anlass ist keiner der genannten, oder vor 1940 (andere Fassung nicht gelesen).

@key 10001702/p860/t1 -/
def ueberschuss860Cent (stichtag : Datum) (anlass : Anlass860) (reinerloesOderVerguetungCent gueterVersicherungswertCent : Nat) :
    Option Nat :=
  if ab860 stichtag then
    match anlass with
    | .sonstiger => none
    | _ => some (reinerloesOderVerguetungCent - gueterVersicherungswertCent)
  else none

/-- § 860: Beim Totalverlust des imaginären Gewinns (§ 856) wird der Überschuss von der Versicherungssumme des Gewinns abgezogen; die Summe wirkt nur bis zum Versicherungswert des Gewinns (§ 786). ‚none‘: kein solcher Totalverlust, oder vor 1940.

@key 10001702/p860/t1 -/
def gewinnZahlung860Cent (stichtag : Datum) (totalverlust : Wertung) (gewinnSummeCent gewinnWertCent : Nat) (anlass : Anlass860)
    (reinerloesOderVerguetungCent gueterVersicherungswertCent : Nat) : Option Nat :=
  if ab860 stichtag && totalverlust = .ja then
    some (wirksameSumme gewinnSummeCent gewinnWertCent - (ueberschuss860Cent stichtag anlass reinerloesOderVerguetungCent gueterVersicherungswertCent).getD 0)
  else none

/-! ## Sätze -/

/-- Muster: nichts davon. -/
def nichts854 : Lage854 := ⟨.nein, .nein, .nein, .nein, .nein⟩

/-- **Befund (§ 854):** Jeder der genannten Wege genügt; gerettete Teile schaden beim Schiff nicht. -/
theorem totalverlust_854 :
    totalverlust854 true false { nichts854 with zugrundeGegangen := .ja } = .ja ∧
      totalverlust854 true false { nichts854 with ohneAussichtEntzogen := .ja } = .ja ∧
      totalverlust854 false false { nichts854 with unrettbarGesunken := .ja } = .ja ∧
      totalverlust854 false false { nichts854 with urspruenglicheBeschaffenheitZerstoert := .ja } = .ja ∧
      totalverlust854 false false { nichts854 with fuerGutePriseErklaert := .ja } = .ja ∧
      totalverlust854 true true { nichts854 with zugrundeGegangen := .ja } = .ja ∧
      totalverlust854 false true { nichts854 with zugrundeGegangen := .ja } = .offen ∧
      totalverlust854 true false nichts854 = .nein ∧
      totalverlust854 true false { nichts854 with ohneAussichtEntzogen := .offen } = .offen := by decide

/-- **Befund (§§ 855, 856):** Fracht: die ganze; imaginärer Gewinn und Provision: die Güter nicht angekommen. -/
theorem totalverlust_855_856 :
    totalverlustFracht855 1000 1000 = .ja ∧ totalverlustFracht855 1000 999 = .nein ∧ totalverlustFracht855 0 0 = .offen ∧
      totalverlustGewinn856 true .nein = .ja ∧ totalverlustGewinn856 true .ja = .nein ∧
      totalverlustGewinn856 true .offen = .offen ∧ totalverlustGewinn856 false .nein = .offen := by decide

/-- **Befund (§ 857):** Zwei Wege: Totalverlust der Sicherheiten, oder andere Unfälle, nach deren Folgen nichts übrig ist. -/
theorem totalverlust_857 :
    totalverlustBodmerei857 .ja .nein .nein (some 500) = .ja ∧
      totalverlustBodmerei857 .nein .ja .ja (some 0) = .ja ∧
      totalverlustBodmerei857 .nein .ja .ja (some 1) = .nein ∧
      totalverlustBodmerei857 .nein .ja .nein (some 0) = .nein ∧
      totalverlustBodmerei857 .nein .nein .ja (some 0) = .nein ∧
      totalverlustBodmerei857 .nein .ja .ja none = .offen := by decide

/-- **Befund (§ 858):** Volle Summe (höchstens der Wert), abzüglich des ersparten Teils nach § 800. Unterversichert mit Ersparnis (Wert 100 000, Summe 80 000, erspart 10 000): zwischen 70 000 und 72 000. -/
theorem zahlung_858 :
    zahlung858Cent 10000 10000 .sonstige 2000 500 = ⟨10000, 10000⟩ ∧
      zahlung858Cent 10000 10000 .ausruestungOderHeuer 2000 500 = ⟨9500, 9500⟩ ∧
      zahlung858Cent 12000 10000 .sonstige 0 0 = ⟨10000, 10000⟩ ∧
      zahlung858Cent 8000 10000 .gueterFrachtOderReisekosten 2000 3000 = ⟨6000, 6400⟩ ∧
      zahlung858Cent 8000000 10000000 .ausruestungOderHeuer 1000000 1000000 = ⟨7000000, 7200000⟩ ∧
      zahlung858Cent 2 3 .ausruestungOderHeuer 1 1 = ⟨1, 2⟩ := by decide

/-- **Befund (§ 858):** Nie mehr als die Versicherungssumme und der Wert. -/
theorem zahlung_858_deckel (s w k e : Nat) (d : Deckung800) :
    (zahlung858Cent s w d k e).untereCent ≤ s ∧ (zahlung858Cent s w d k e).untereCent ≤ w ∧
      (zahlung858Cent s w d k e).obereCent ≤ s ∧ (zahlung858Cent s w d k e).obereCent ≤ w := by
  have h := AustrianLawLean.UGB.SeeversicherungEntschaedigung.nie_mehr_als_schaden_summe_wert s w (w - abzug800Cent d k e)
  refine ⟨?_, ?_, h.2.1, h.2.2⟩ <;> (unfold zahlung858Cent wirksameSumme; dsimp only; omega)

/-- **Befund (§ 859 Abs 1):** Wert 100 000, Summe 80 000, gerettet 50 000: abgezogen werden 40 000. -/
theorem rettung_859 :
    zahlung859 8000000 10000000 .sonstige 0 0 5000000 .ja = some ⟨4000000, 4000000⟩ ∧
      zahlung859 10000000 10000000 .sonstige 0 0 5000000 .ja = some ⟨5000000, 5000000⟩ ∧
      zahlung859 8000000 10000000 .sonstige 0 0 20000000 .ja = some ⟨0, 0⟩ ∧
      zahlung859 8000000 10000000 .sonstige 0 0 5000000 .nein = some ⟨8000000, 8000000⟩ ∧
      zahlung859 8000000 10000000 .sonstige 0 0 5000000 .offen = none ∧
      zahlung859 8000000 10000000 .sonstige 0 0 0 .offen = some ⟨8000000, 8000000⟩ ∧
      zahlung859 10000000 10000000 .ausruestungOderHeuer 1000000 1000000 0 .ja = some ⟨9000000, 9000000⟩ ∧
      zahlung859 8000000 10000000 .ausruestungOderHeuer 1000000 1000000 5000000 .ja = some ⟨3000000, 3200000⟩ ∧
      zahlung859 8000000 10000000 .ausruestungOderHeuer 1000000 1000000 5000000 .nein = some ⟨7000000, 7200000⟩ ∧
      zahlung859 2 3 .sonstige 0 0 1 .ja = some ⟨1, 2⟩ := by decide

/-- **Befund (§ 859 Abs 3):** Nach der Zahlung Gerettetes gebührt dem Versicherer, auch über dem Versicherungswert, bei Unterversicherung anteilig. -/
theorem nachtraegliche_rettung_859 :
    anspruchNachZahlung859 8000000 10000000 5000000 .nein = some ⟨4000000, 4000000⟩ ∧
      anspruchNachZahlung859 10000000 10000000 5000000 .nein = some ⟨5000000, 5000000⟩ ∧
      anspruchNachZahlung859 8000000 10000000 5000000 .ja = some ⟨0, 0⟩ ∧
      anspruchNachZahlung859 8000000 10000000 5000000 .offen = none ∧
      anspruchNachZahlung859 10000 10000 15000 .nein = some ⟨15000, 15000⟩ ∧
      anspruchNachZahlung859 8000 10000 15000 .nein = some ⟨12000, 12000⟩ ∧
      anspruchNachZahlung859 15000 15000 20000 .nein = some ⟨20000, 20000⟩ ∧
      anspruchNachZahlung859 2 3 1 .nein = some ⟨0, 1⟩ := by decide

/-- **Befund (§ 859 Abs 1):** Die Zahlung ist nie höher als die volle Summe. -/
theorem zahlung_859_deckel (s w k e r : Nat) (d : Deckung800) (v : Wertung) (z : Spanne) (h : zahlung859 s w d k e r v = some z) :
    z.untereCent ≤ s ∧ z.obereCent ≤ s := by
  have hv := zahlung_858_deckel s w k e d
  have key : ∀ x y : Nat, x ≤ s → y ≤ s → some (⟨x, y⟩ : Spanne) = some z → z.untereCent ≤ s ∧ z.obereCent ≤ s := by
    intro x y hx hy e
    cases e
    exact ⟨hx, hy⟩
  unfold zahlung859 at h
  dsimp only at h
  cases v with
  | ja => exact key _ _ (by omega) (by omega) h
  | nein => exact key _ _ hv.1 hv.2.2.1 h
  | offen =>
    dsimp only at h
    split at h
    · exact key _ _ (by omega) (by omega) h
    · exact absurd h (by simp)

/-- **Befund (§ 859 Abs 2):** Die Rechte gehen erst mit der Zahlung über. -/
theorem uebergang_859 :
    uebergang859 .ja .ja = .ja ∧ uebergang859 .ja .nein = .offen ∧ uebergang859 .nein .ja = .offen ∧
      uebergang859 .offen .ja = .offen := by decide

/-- **Befund (§ 860):** Güterwert 10 000, Reinerlös 12 000, Gewinnsumme 3 000: gezahlt werden 1 000; ohne Überschuss die Gewinnsumme, höchstens bis zum Versicherungswert des Gewinns. Vor 1940 keine Antwort. -/
theorem ueberschuss_860 :
    gewinnZahlung860Cent ⟨2026, 1, 1⟩ .ja 3000 3000 .guenstigVerkauft 12000 10000 = some 1000 ∧
      gewinnZahlung860Cent ⟨2026, 1, 1⟩ .ja 3000 3000 .grosseHaverei 9000 10000 = some 3000 ∧
      gewinnZahlung860Cent ⟨2026, 1, 1⟩ .ja 3000 2500 .grosseHaverei 9000 10000 = some 2500 ∧
      gewinnZahlung860Cent ⟨2026, 1, 1⟩ .ja 3000 5000 .grosseHaverei 9000 10000 = some 3000 ∧
      gewinnZahlung860Cent ⟨2026, 1, 1⟩ .ja 3000 3000 .ersatzNach541und658 20000 10000 = some 0 ∧
      gewinnZahlung860Cent ⟨2026, 1, 1⟩ .ja 3000 3000 .sonstiger 20000 10000 = some 3000 ∧
      gewinnZahlung860Cent ⟨2026, 1, 1⟩ .offen 3000 3000 .guenstigVerkauft 12000 10000 = none ∧
      gewinnZahlung860Cent ⟨1940, 1, 1⟩ .ja 3000 3000 .guenstigVerkauft 12000 10000 = some 1000 ∧
      gewinnZahlung860Cent ⟨1939, 12, 31⟩ .ja 3000 3000 .guenstigVerkauft 12000 10000 = none ∧
      ueberschuss860Cent ⟨1939, 12, 31⟩ .guenstigVerkauft 12000 10000 = none ∧
      ueberschuss860Cent ⟨1940, 1, 1⟩ .guenstigVerkauft 12000 10000 = some 2000 ∧
      ueberschuss860Cent ⟨2026, 1, 1⟩ .sonstiger 12000 10000 = none := by decide

/-- **Befund (§ 860):** Die Zahlung für den Gewinn ist nie höher als seine Versicherungssumme und sein Versicherungswert. -/
theorem gewinn_860_deckel (d : Datum) (t : Wertung) (g gw r w : Nat) (an : Anlass860) (z : Nat)
    (h : gewinnZahlung860Cent d t g gw an r w = some z) : z ≤ g ∧ z ≤ gw := by
  unfold gewinnZahlung860Cent wirksameSumme at h
  split at h
  · cases h; omega
  · exact absurd h (by simp)

end AustrianLawLean.UGB.SeeversicherungTotalverlust
