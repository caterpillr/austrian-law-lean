import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Geschäfte, Hotels, Bibliotheken: Filme und Musik vorführen, verwaiste und nicht verfügbare Werke (§§ 56, 56a, 56b, 56d, 56e, 56f UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 56 (`NOR12024458`), § 56a (`NOR40041630`),
§ 56b (`NOR12038407`), § 56d (`NOR12038409`), § 56e (`NOR40167956`), § 56f (`NOR40241408`).

* **Elektrogeschäft (§ 56):** Vorführen, soweit nötig, um Kunden Träger und Geräte zu zeigen.
* **Hotel (§ 56d):** Gästen gratis Filme von gekauften Trägern zeigen, wenn die Erstaufführung mindestens zwei Jahre zurückliegt, gegen Vergütung.
* **Bibliothek (§ 56b):** höchstens zwei Besucher zugleich, nicht zu Erwerbszwecken.
* **Verwaiste Werke (§ 56e):** nach sorgfältiger Suche, mit Protokoll; taucht der Berechtigte auf, ist Schluss und es kann Vergütung verlangt werden, zehn Jahre lang.
* **Nicht verfügbare Werke (§ 56f):** Kulturerbe darf sie nicht kommerziell ins Netz stellen, nach sechs Monaten Information im EU-Portal, solange niemand widerspricht.
* **Geltung:** Gerechnet ist die Fassung vom 29. Dezember 2026. In dieser Fassung gelten § 56 seit 1. Juni 1973, §§ 56b und 56d seit 1. April 1996, § 56a seit 1. Juli 2003, § 56e seit 29. Oktober 2014 und § 56f seit 1. Jänner 2022. Ältere Fälle sind nicht geprüft; bei § 56f ist eine Nutzung vor 2022 `offen`.

## Zweifel

* **Zwei Jahre seit der Erstaufführung (§ 56d Abs 1 Z 1):** Am zweiten Jahrestag selbst ist es `offen` („mindestens zwei Jahre vergangen“).
* **Verjährung der Vergütung (§ 56e Abs 6 Satz 4):** Die Hemmung im Frühjahr 2020 wird mitgerechnet. Unterbrechung und sonstige Hemmung sind eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10001848/p56e/abs3/satz4: Verordnungsermächtigung für den Justizminister.
* @nicht-modelliert 10001848/p56e/abs3/satz3: Mindestliste geeigneter Quellen aus dem Anhang der Richtlinie 2012/28/EU, nicht eingelesen.
* @nicht-modelliert 10001848/p56e/abs6/satz3: Bemessungsregel (Nutzung im Staat der Einrichtung), Höhe ist eine Wertung.
* @nicht-modelliert 10001848/p56e/abs5/s1: Weiterleitungspflicht der Aufsichtsbehörde.
* @nicht-modelliert 10001848/p56f/abs7/satz1: Meldepflicht an das EU-Portal; ihr Ergebnis ist die dort zugängliche Information, die `nichtVerfuegbaresWerkGreift` mit `sechsMonateImPortal` rechnet.
* @nicht-modelliert 10001848/p56f/abs2: Kollisionsregel (Ort der Nutzung ist der Sitzstaat der Einrichtung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 56, 56a, 56b, 56d, 56e, 56f UrhG: Elektrohandel, Hotel, Bibliothek, verwaiste und nicht verfügbare Werke | `hotelfilm_beispiele`, `verwaiste_beispiele`

namespace AustrianLawLean.UrhG.SammlungenUndBetriebe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt nurUeberVerwertungsgesellschaft verguetungGeschuldet)

/-- § 56 Abs 1 und 3: Darf ein Betrieb, der Bild- oder Schallträger oder Geräte dafür herstellt, vertreibt oder repariert, vorführen und auf Träger aufnehmen, soweit nötig, um Kunden die Ware zu zeigen oder die Brauchbarkeit zu prüfen? Nicht mit einem rechtswidrigen Träger.
    * @key 10001848/p56/abs1
    * @key 10001848/p56/abs3 -/
def vorfuehrungImGeschaeftGreift (passenderBetrieb notwendigZurBekanntmachungOderPruefung : Wertung) (rechtswidrigerTraeger : Bool) : Wertung :=
  allesErfuellt [passenderBetrieb, notwendigZurBekanntmachungOderPruefung, ofBool (!rechtswidrigerTraeger)]

/-- § 56 Abs 2: Dasselbe für Rundfunk in Betrieben, die Rundfunkgeräte herstellen, vertreiben oder reparieren.
    * @key 10001848/p56/abs2 -/
def rundfunkImGeraeteGeschaeftGreift (rundfunkgeraeteBetrieb notwendig : Wertung) : Wertung := und rundfunkgeraeteBetrieb notwendig

/-- § 56a: Überlassen veröffentlichter Bild- oder Schallträger (samt Kopie dafür) an eine nicht kommerzielle wissenschaftliche Anstalt öffentlichen Rechts des Bundes für audiovisuelle Medien.
    * @key 10001848/p56a/abs1/satz1
    * @key 10001848/p56a/abs1/satz2
    * @key 10001848/p56a/abs2 -/
def abgabeAnMedienanstaltGreift (veroeffentlicht passendeAnstalt : Wertung) (rechtswidrigerTraeger : Bool) : Wertung :=
  allesErfuellt [veroeffentlicht, passendeAnstalt, ofBool (!rechtswidrigerTraeger)]

/-- § 56b Abs 1 und 2: Öffentlich zugängliche Einrichtung führt Träger für höchstens zwei Besucher vor, nicht zu Erwerbszwecken, nicht mit rechtswidrigem Träger.
    * @key 10001848/p56b/abs1/satz1
    * @key 10001848/p56b/abs2 -/
def bibliotheksVorfuehrungGreift (oeffentlicheEinrichtung : Wertung) (besucher : Nat) (zuErwerbszwecken rechtswidrigerTraeger : Bool) : Wertung :=
  allesErfuellt [oeffentlicheEinrichtung, ofBool (decide (besucher ≤ 2) && !zuErwerbszwecken && !rechtswidrigerTraeger)]

/-- **Vergütung in der Bibliothek:** Für die Vorführung nach § 56b Abs 1 ist eine Vergütung geschuldet, die nur eine Verwertungsgesellschaft verlangt.
    * @key 10001848/p56b/abs1/satz2
    * @key 10001848/p56b/abs1/satz3 -/
theorem verguetung_bibliothek :
    verguetungGeschuldet (bibliotheksVorfuehrungGreift ja 2 false false) = ja ∧ verguetungGeschuldet (bibliotheksVorfuehrungGreift ja 3 false false) = offen ∧ nurUeberVerwertungsgesellschaft ja false = nein := by decide

/-- **Geschäft und Bibliothek:** Im Elektrohandel darf der Fernseher vorgeführt werden, soweit nötig. Die Bibliothek darf zwei Personen vorführen, drei nicht. -/
theorem geschaeft_und_bibliothek :
    vorfuehrungImGeschaeftGreift ja ja false = ja ∧ vorfuehrungImGeschaeftGreift ja nein false = nein ∧ vorfuehrungImGeschaeftGreift nein ja false = nein ∧ vorfuehrungImGeschaeftGreift ja ja true = nein ∧
    rundfunkImGeraeteGeschaeftGreift ja ja = ja ∧ rundfunkImGeraeteGeschaeftGreift nein ja = nein ∧
    abgabeAnMedienanstaltGreift ja ja false = ja ∧ abgabeAnMedienanstaltGreift ja nein false = nein ∧ abgabeAnMedienanstaltGreift nein ja false = nein ∧ abgabeAnMedienanstaltGreift ja ja true = nein ∧
    bibliotheksVorfuehrungGreift ja 2 false false = ja ∧ bibliotheksVorfuehrungGreift ja 3 false false = nein ∧ bibliotheksVorfuehrungGreift ja 1 true false = nein ∧ bibliotheksVorfuehrungGreift ja 1 false true = nein ∧ bibliotheksVorfuehrungGreift nein 1 false false = nein := by decide

/-- Sind seit der Erstaufführung mindestens zwei Jahre vergangen? Am zweiten Jahrestag selbst `offen`, bei unmöglicher Datumsfolge `offen`. -/
def zweiJahreVergangen (erstauffuehrung heute : Datum) : Wertung :=
  if heute.lt erstauffuehrung then offen
  else if (erstauffuehrung.plusJahre 2).lt heute then ja
  else if heute.lt (erstauffuehrung.plusJahre 2) then nein else offen

/-- § 56d Abs 1: Beherbergungsunternehmer führen Filme für aufgenommene Gäste auf: Erstaufführung (in Österreich, auf Deutsch oder in einer Volksgruppensprache) mindestens zwei Jahre her, gekaufter Träger mit zulässiger Verbreitung, ohne Entgelt.
    * @key 10001848/p56d/abs1/satz1
    * @key 10001848/p56d/abs1/z1
    * @key 10001848/p56d/abs1/z2
    * @key 10001848/p56d/abs1/z3 -/
def hotelfilmGreift (fuerAufgenommeneGaeste handelsTraegerZulaessigVerbreitet ohneEntgelt : Wertung) (erstauffuehrung heute : Datum) : Wertung :=
  allesErfuellt [fuerAufgenommeneGaeste, zweiJahreVergangen erstauffuehrung heute, handelsTraegerZulaessigVerbreitet, ohneEntgelt]

/-- **Film im Gasthof:** Ein gekaufter Film, dessen Kinostart gut zwei Jahre her ist, darf den Gästen gratis gezeigt werden. Vor dem zweiten Jahrestag nicht, an ihm ist es offen. -/
theorem hotelfilm_beispiele :
    hotelfilmGreift ja ja ja ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = ja ∧ hotelfilmGreift ja ja ja ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = offen ∧ hotelfilmGreift ja ja ja ⟨2024, 3, 1⟩ ⟨2026, 2, 28⟩ = nein ∧ hotelfilmGreift ja ja ja ⟨2024, 3, 1⟩ ⟨2023, 3, 1⟩ = offen ∧
    hotelfilmGreift nein ja ja ⟨2000, 1, 1⟩ ⟨2026, 3, 2⟩ = nein ∧ hotelfilmGreift ja nein ja ⟨2000, 1, 1⟩ ⟨2026, 3, 2⟩ = nein ∧ hotelfilmGreift ja ja nein ⟨2000, 1, 1⟩ ⟨2026, 3, 2⟩ = nein := by decide

/-- **Vergütung im Hotel:** Für die Aufführung nach § 56d Abs 1 ist eine Vergütung geschuldet, die nur eine Verwertungsgesellschaft verlangt.
    * @key 10001848/p56d/abs2/satz1
    * @key 10001848/p56d/abs2/satz2 -/
theorem verguetung_hotel :
    verguetungGeschuldet (hotelfilmGreift ja ja ja ⟨2000, 1, 1⟩ ⟨2026, 3, 2⟩) = ja ∧ nurUeberVerwertungsgesellschaft ja false = nein := by decide

/-! ## Verwaiste Werke (§ 56e) -/

/-- Die Eigenschaften eines verwaisten Werkes (§ 56e Abs 1). -/
structure Verwaist where
  /-- Öffentlich zugängliche Einrichtung, die Werkstücke sammelt. -/
  sammlung : Wertung
  /-- Keine berechtigte Person bekannt. -/
  keineBerechtigtePersonBekannt : Wertung
  /-- Dient den Gemeinwohlaufgaben und ist unentgeltlich oder höchstens kostendeckend (Z 1). -/
  gemeinwohlUndKostendeckend : Wertung
  /-- Werk in der Sammlung, in Schriftform oder auf Schallträger oder Laufbildern (Z 2). -/
  schriftOderTonBild : Wertung
  /-- In EU/EWR erschienen, mit Einwilligung gesendet oder von der Einrichtung zugänglich gemacht, wobei kein Widerspruch zu erwarten ist (Z 3). -/
  veroeffentlichtInEuEwr : Wertung
  /-- Sorgfältige Suche dokumentiert und gemeldet oder in der EU-Datenbank erfasst (Z 4). -/
  sucheDokumentiertOderErfasst : Wertung
  deriving DecidableEq, Repr

/-- § 56e Abs 1: Darf die Sammlung eigene Werkstücke kopieren und zur Verfügung stellen?
    * @key 10001848/p56e/abs1/satz1
    * @key 10001848/p56e/abs1/z1
    * @key 10001848/p56e/abs1/z2/satz1
    * @key 10001848/p56e/abs1/z2/lita
    * @key 10001848/p56e/abs1/z2/litb
    * @key 10001848/p56e/abs1/z3/satz1
    * @key 10001848/p56e/abs1/z3/lita
    * @key 10001848/p56e/abs1/z3/litb
    * @key 10001848/p56e/abs1/z3/litc
    * @key 10001848/p56e/abs1/z4/satz1
    * @key 10001848/p56e/abs1/z4/lita
    * @key 10001848/p56e/abs1/z4/litb -/
def verwaistesWerkGreift (v : Verwaist) : Wertung :=
  allesErfuellt [v.sammlung, v.keineBerechtigtePersonBekannt, v.gemeinwohlUndKostendeckend, v.schriftOderTonBild, v.veroeffentlichtInEuEwr, v.sucheDokumentiertOderErfasst]

/-- § 56e Abs 2: Öffentlich-rechtliche Rundfunkunternehmer: Werke auf Schallträger oder Laufbildern, vor dem 1. Jänner 2003 in ihrem oder eines anderen öffentlich-rechtlichen Senders Auftrag hergestellt und archiviert, unter den Voraussetzungen der Z 1, 3 und 4.
    * @key 10001848/p56e/abs2 -/
def rundfunkArchivGreift (oeffentlichRechtlich : Wertung) (hergestellt : Datum) (imAuftragUndArchiviert voraussetzungenZ134 : Wertung) : Wertung :=
  allesErfuellt [oeffentlichRechtlich, ofBool (hergestellt.lt ⟨2003, 1, 1⟩), imAuftragUndArchiviert, voraussetzungenZ134]

/-- § 56e Abs 3 und Abs 4 Satz 4: War die Suche sorgfältig? Geeignete Quellen nach Treu und Glauben vor der Nutzung; bei Hinweisen auf Rechteinhaber-Informationen im Ausland sind auch die Quellen dort zu konsultieren.
    * @key 10001848/p56e/abs3/satz1
    * @key 10001848/p56e/abs3/satz2
    * @key 10001848/p56e/abs4/satz4 -/
def sucheSorgfaeltig (vorDerNutzung geeigneteQuellenNachTreuUndGlauben hinweiseAufAusland auslandKonsultiert : Wertung) : Wertung :=
  allesErfuellt [vorDerNutzung, geeigneteQuellenNachTreuUndGlauben, oder hinweiseAufAusland.nicht auslandKonsultiert]

/-- § 56e Abs 4: Ist in Österreich zu suchen? Wenn das Werk hier erschienen oder zuerst gesendet wurde, der Filmhersteller hier Sitz oder Aufenthalt hat oder (bei nie erschienenen oder gesendeten Werken) die zugänglich machende Einrichtung hier liegt. Andere Länder sind bei Hinweisen auch zu konsultieren.
    * @key 10001848/p56e/abs4/satz1
    * @key 10001848/p56e/abs4/satz2
    * @key 10001848/p56e/abs4/satz3 -/
def sucheInOesterreich (hierErschienenOderZuerstGesendet filmherstellerHier nieErschienenUndEinrichtungHier : Wertung) : Wertung :=
  oder hierErschienenOderZuerstGesendet (oder filmherstellerHier nieErschienenUndEinrichtungHier)

/-- Was der Aufsichtsbehörde zu melden ist (§ 56e Abs 5 Satz 3). -/
inductive Meldung where
  | werkbezeichnung | nutzungsart | berechtigtePersonGefunden | kontaktdaten
  deriving DecidableEq, Repr

/-- § 56e Abs 5: Die Suche ist zu protokollieren; die Meldung umfasst diese Angaben. Die nachträglich gefundene Person nur, wenn es sie gibt.
    * @key 10001848/p56e/abs5/satz1
    * @key 10001848/p56e/abs5/satz3
    * @key 10001848/p56e/abs5/z1
    * @key 10001848/p56e/abs5/z2
    * @key 10001848/p56e/abs5/z3
    * @key 10001848/p56e/abs5/z4 -/
def meldeInhalt (personGefunden : Bool) : List Meldung :=
  [.werkbezeichnung, .nutzungsart, .kontaktdaten] ++ (if personGefunden then [.berechtigtePersonGefunden] else [])

/-- § 56e Abs 5 Satz 2: Muss das Suchprotokoll noch aufbewahrt werden? Während der Nutzung und sieben Jahre nach deren Ende. Nutzung läuft noch: `ende = none`.
    * @key 10001848/p56e/abs5/satz2 -/
def protokollAufzubewahren (ende : Option Datum) (heute : Datum) : Wertung :=
  match ende with
  | none => ja
  | some e => if heute.lt e then offen else ofBool (heute.le (e.plusJahre 7))

/-- § 56e Abs 6 Satz 1: Die Einrichtung erfährt, wer berechtigt ist: weitere Nutzung nur noch mit Zustimmung.
    * @key 10001848/p56e/abs6/satz1 -/
def weiterNutzenOhneZustimmungNachKenntnis (kenntnisVonIdentitaetUndAufenthalt : Wertung) : Wertung :=
  match kenntnisVonIdentitaetUndAufenthalt with
  | .ja => nein
  | _ => offen

/-- § 56e Abs 6 Satz 2 und 4: Kann die berechtigte Person für die frühere Nutzung noch Vergütung verlangen? Verjährung zehn Jahre ab der Nutzung. `keineWeitereHemmungOderUnterbrechung`: Ohne sie ist der Anspruch nach Ablauf verjährt.
    * @key 10001848/p56e/abs6/satz2
    * @key 10001848/p56e/abs6/satz4 -/
def verguetungFuerFruehereNutzung (nutzung verlangtAm : Datum) (keineWeitereHemmungOderUnterbrechung : Bool) : Wertung :=
  if verlangtAm.lt nutzung then offen
  else
    let p := Grundlagen.HemmungFruehjahr2020.endenMonate (Grundlagen.Fristende.argKalender .offen) nutzung (·.plusJahre 10)
    let w := Grundlagen.HemmungFruehjahr2020.beideEnden p (fun e => Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung e verlangtAm)
    if keineWeitereHemmungOderUnterbrechung then w else oder w offen

/-- **Verwaistes Werk:** Das Archiv darf digitalisieren, wenn die Suche sorgfältig war. Taucht die Rechteinhaberin nach neun Jahren auf, bekommt sie noch Vergütung, nach zehn Jahren und einem Tag nicht mehr (ohne Hemmung). -/
theorem verwaiste_beispiele :
    verwaistesWerkGreift ⟨ja, ja, ja, ja, ja, ja⟩ = ja ∧ verwaistesWerkGreift ⟨ja, ja, ja, ja, ja, nein⟩ = nein ∧ verwaistesWerkGreift ⟨ja, nein, ja, ja, ja, ja⟩ = nein ∧
    rundfunkArchivGreift ja ⟨2002, 12, 31⟩ ja ja = ja ∧ rundfunkArchivGreift ja ⟨2003, 1, 1⟩ ja ja = nein ∧ rundfunkArchivGreift nein ⟨1990, 1, 1⟩ ja ja = nein ∧
    sucheSorgfaeltig ja ja nein nein = ja ∧ sucheSorgfaeltig nein ja nein nein = nein ∧ sucheSorgfaeltig ja nein nein nein = nein ∧ sucheSorgfaeltig ja ja ja nein = nein ∧ sucheSorgfaeltig ja ja ja ja = ja ∧ sucheInOesterreich ja nein nein = ja ∧ sucheInOesterreich nein ja nein = ja ∧ sucheInOesterreich nein nein ja = ja ∧ sucheInOesterreich nein nein nein = nein ∧
    (meldeInhalt false).length = 3 ∧ (meldeInhalt true).contains .berechtigtePersonGefunden ∧
    protokollAufzubewahren none ⟨2040, 1, 1⟩ = ja ∧ protokollAufzubewahren (some ⟨2026, 3, 10⟩) ⟨2033, 3, 10⟩ = ja ∧ protokollAufzubewahren (some ⟨2026, 3, 10⟩) ⟨2033, 3, 11⟩ = nein ∧ protokollAufzubewahren (some ⟨2026, 3, 10⟩) ⟨2026, 3, 9⟩ = offen ∧
    weiterNutzenOhneZustimmungNachKenntnis ja = nein ∧ weiterNutzenOhneZustimmungNachKenntnis nein = offen := by decide

/-- **Verjährung:** Nutzung am 10. März 2023, Frist bis 10. März 2033: an diesem Tag noch, am 11. nicht mehr. Ist eine Hemmung nicht ausgeschlossen, bleibt es danach `offen`. -/
theorem verjaehrung_verwaistes_werk :
    verguetungFuerFruehereNutzung ⟨2023, 3, 10⟩ ⟨2033, 3, 10⟩ true = ja ∧ verguetungFuerFruehereNutzung ⟨2023, 3, 10⟩ ⟨2033, 3, 11⟩ true = nein ∧ verguetungFuerFruehereNutzung ⟨2023, 3, 10⟩ ⟨2033, 3, 11⟩ false = offen ∧
    verguetungFuerFruehereNutzung ⟨2023, 3, 10⟩ ⟨2023, 3, 9⟩ true = offen := by decide

/-- **Jede Voraussetzung zählt:** Fehlt die Sammlung, die Gemeinwohlaufgabe oder die Schriftform, trägt § 56e nicht; beim Rundfunkarchiv ebenso. -/
theorem jede_voraussetzung_zaehlt_verwaist :
    verwaistesWerkGreift ⟨nein, ja, ja, ja, ja, ja⟩ = nein ∧ verwaistesWerkGreift ⟨ja, ja, nein, ja, ja, ja⟩ = nein ∧ verwaistesWerkGreift ⟨ja, ja, ja, nein, ja, ja⟩ = nein ∧ verwaistesWerkGreift ⟨ja, ja, ja, ja, nein, ja⟩ = nein ∧
    rundfunkArchivGreift ja ⟨1990, 1, 1⟩ nein ja = nein ∧ rundfunkArchivGreift ja ⟨1990, 1, 1⟩ ja nein = nein := by decide

/-! ## Nicht verfügbare Werke (§ 56f) -/

/-- § 56f Abs 4 und 5: Ist das Werk nicht verfügbar? In keiner Fassung und Veröffentlichungsform für die Öffentlichkeit erhältlich (Bearbeitungen und Übersetzungen zählen nicht mit), oder nach Treu und Glauben und vertretbaren Erhebungen auf den üblichen Wegen nicht erhältlich.
    * @key 10001848/p56f/abs4/satz1
    * @key 10001848/p56f/abs4/satz2
    * @key 10001848/p56f/abs5 -/
def nichtVerfuegbar (keineFassungOderFormErhaeltlich nachErhebungenNichtErhaeltlich : Wertung) : Wertung := oder keineFassungOderFormErhaeltlich nachErhebungenNichtErhaeltlich

/-- § 56f Abs 6: Darf eine ganze Reihe als nicht verfügbar genutzt werden? Alle Werke müssen voraussichtlich nicht verfügbar sein und die Reihe darf nicht überwiegend aus Drittstaatswerken (zuerst dort erschienen, Produzenten dort, Drittstaatsangehörige) bestehen.
    * @key 10001848/p56f/abs6/satz1
    * @key 10001848/p56f/abs6/satz2
    * @key 10001848/p56f/abs6/z1
    * @key 10001848/p56f/abs6/z2
    * @key 10001848/p56f/abs6/z3
    * @key 10001848/p56f/abs6/s1 -/
def reiheNutzbar (alleVoraussichtlichNichtVerfuegbar : Wertung) (drittstaatsAnteilProzent : Nat) : Wertung :=
  und alleVoraussichtlichNichtVerfuegbar (ofBool (decide (drittstaatsAnteilProzent ≤ 50)))

/-- Seit sechs Monaten im EU-Portal (§ 56f Abs 1 Z 2): am Stichtag selbst `offen`. -/
def sechsMonateImPortal (seit heute : Datum) : Wertung :=
  if heute.lt seit then offen else if (seit.plusMonate 6).lt heute then ja else if heute.lt (seit.plusMonate 6) then nein else offen

/-- § 56f Abs 1 und 8: Darf das Kulturerbe das Werk auf einer nicht kommerziellen Website zugänglich machen (nur Vervielfältigen geht schon früher, `vorbereitendeKopie`)? `keineVerwertungsgesellschaftNimmtWahr`, Werk dauerhaft in der Sammlung, Information im Portal seit sechs Monaten, kein Widerspruch.
    * @key 10001848/p56f/abs1/satz1
    * @key 10001848/p56f/abs1/z1
    * @key 10001848/p56f/abs1/z2
    * @key 10001848/p56f/abs1/z3 -/
def nichtVerfuegbaresWerkGreift (heute seitImPortal : Datum) (kulturerbe nichtVerfuegbarW keineVerwertungsgesellschaft dauerhaftInSammlung nichtKommerzielleWebsite : Wertung) (widersprochen : Bool) : Wertung :=
  if heute.lt ⟨2022, 1, 1⟩ then offen else
  allesErfuellt [kulturerbe, nichtVerfuegbarW, keineVerwertungsgesellschaft, dauerhaftInSammlung, nichtKommerzielleWebsite, sechsMonateImPortal seitImPortal heute, ofBool (!widersprochen)]

/-- § 56f Abs 1 Z 2 Halbsatz 2: Vervielfältigen darf das Kulturerbe schon vor Ablauf der sechs Monate, um das Werk auf einer nicht kommerziellen Website zugänglich zu machen.
    * @key 10001848/p56f/abs1/z2 -/
def vorbereitendeKopie (heute : Datum) (kulturerbe nichtVerfuegbarW keineVerwertungsgesellschaft dauerhaftInSammlung nichtKommerzielleWebsite : Wertung) (widersprochen : Bool) : Wertung :=
  if heute.lt ⟨2022, 1, 1⟩ then offen else
  allesErfuellt [kulturerbe, nichtVerfuegbarW, keineVerwertungsgesellschaft, dauerhaftInSammlung, nichtKommerzielleWebsite, ofBool (!widersprochen)]

/-- § 56f Abs 3: Der Urheber kann jederzeit widersprechen; die Einrichtung muss binnen angemessener Frist nach Zugang aufhören.
    * @key 10001848/p56f/abs3/satz1
    * @key 10001848/p56f/abs3/satz2 -/
def nachWiderspruchAufzuhoeren (widerspruchZugegangen angemesseneFristAbgelaufen : Wertung) : Wertung := und widerspruchZugegangen angemesseneFristAbgelaufen

/-- § 56f Abs 7 Satz 2: Sind weitere zumutbare Informationsmaßnahmen nötig? Wenn die Urheber damit voraussichtlich besser erreicht werden.
    * @key 10001848/p56f/abs7/satz2 -/
def weitereInformationNoetig (nutzungBeabsichtigt andereMassnahmenErreichenBesser : Wertung) : Wertung :=
  match und nutzungBeabsichtigt andereMassnahmenErreichenBesser with
  | .ja => ja
  | _ => offen

/-- **Vergriffene Filme ins Netz:** Nach sechs Monaten im Portal ja, vorher nur kopieren. Nach Widerspruch nicht. -/
theorem nicht_verfuegbare_beispiele :
    nichtVerfuegbaresWerkGreift ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ja ja ja ja ja false = ja ∧ nichtVerfuegbaresWerkGreift ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ ja ja ja ja ja false = offen ∧ nichtVerfuegbaresWerkGreift ⟨2026, 8, 31⟩ ⟨2026, 3, 1⟩ ja ja ja ja ja false = nein ∧
    nichtVerfuegbaresWerkGreift ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ ja ja ja ja ja false = offen ∧ nichtVerfuegbaresWerkGreift ⟨2021, 12, 31⟩ ⟨2021, 1, 1⟩ ja ja ja ja ja false = offen ∧ nichtVerfuegbaresWerkGreift ⟨2022, 1, 1⟩ ⟨2021, 1, 1⟩ ja ja ja ja ja false = ja ∧
    nichtVerfuegbaresWerkGreift ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ja ja ja ja ja true = nein ∧ nichtVerfuegbaresWerkGreift ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ja ja nein ja ja false = nein ∧
    vorbereitendeKopie ⟨2026, 3, 1⟩ ja ja ja ja ja false = ja ∧ vorbereitendeKopie ⟨2026, 3, 1⟩ ja ja ja ja ja true = nein ∧ vorbereitendeKopie ⟨2026, 3, 1⟩ nein ja ja ja ja false = nein ∧ vorbereitendeKopie ⟨2026, 3, 1⟩ ja ja ja ja nein false = nein ∧ vorbereitendeKopie ⟨2022, 1, 1⟩ ja ja ja ja ja false = ja ∧ vorbereitendeKopie ⟨2021, 12, 31⟩ ja ja ja ja ja false = offen ∧
    nichtVerfuegbar ja nein = ja ∧ nichtVerfuegbar nein ja = ja ∧ nichtVerfuegbar nein nein = nein ∧ reiheNutzbar ja 50 = ja ∧ reiheNutzbar ja 51 = nein ∧ reiheNutzbar nein 0 = nein ∧
    nachWiderspruchAufzuhoeren ja ja = ja ∧ nachWiderspruchAufzuhoeren ja nein = nein ∧
    weitereInformationNoetig ja ja = ja ∧ weitereInformationNoetig ja nein = offen ∧ weitereInformationNoetig nein ja = offen := by decide

/-- **Jede Voraussetzung zählt:** Ohne Kulturerbe, ohne Werk in der Sammlung oder ohne nicht kommerzielle Website trägt § 56f nicht. -/
theorem jede_voraussetzung_zaehlt_nicht_verfuegbar :
    nichtVerfuegbaresWerkGreift ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ nein ja ja ja ja false = nein ∧ nichtVerfuegbaresWerkGreift ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ja nein ja ja ja false = nein ∧
    nichtVerfuegbaresWerkGreift ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ja ja ja nein ja false = nein ∧ nichtVerfuegbaresWerkGreift ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ja ja ja ja nein false = nein := by decide

/-- **Vergütung für nicht verfügbare Werke:** Nutzt die Einrichtung nach § 56f Abs 1, schuldet sie eine Vergütung, die nur eine Verwertungsgesellschaft verlangt.
    * @key 10001848/p56f/abs8/satz1
    * @key 10001848/p56f/abs8/satz2 -/
theorem verguetung_nicht_verfuegbar :
    verguetungGeschuldet (nichtVerfuegbaresWerkGreift ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ja ja ja ja ja false) = ja ∧ nurUeberVerwertungsgesellschaft ja false = nein := by decide

end AustrianLawLean.UrhG.SammlungenUndBetriebe
