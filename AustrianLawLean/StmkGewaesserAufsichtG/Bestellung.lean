import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermark, Gewässeraufsichtsorgane: Bestellung, Vertrauenswürdigkeit, Verlust (§§ 1 bis 3, 7)

Keine Rechtsauskunft. Siehe README.

Fassung: Gewässeraufsichtsorgane (Steiermark), Gesetzesnummer `20000991`, RIS, geltende Fassung am 31. Dezember 2026:
§ 2 (`LST40014605`), § 3 (`LST40014606`, seit 27. Mai 1987), § 7 (`LST40014610`), jeweils seit dem 27. Mai 1987; das RIS führt für diese
Bestimmungen keine frühere Fassung auf.

Wortlaut (Auszug, Fassung vom 31. Dezember 2026):
* § 2 Abs 2: „Als vertrauenswürdig gilt insbesondere nicht, wer“ a) „wegen Verbrechens rechtskräftig verurteilt wurde,“ b) „wegen strafbarer Handlung gegen Leib und Leben, gegen die Freiheit, gegen fremdes Vermögen, gegen die Sittlichkeit oder gemeingefährlicher strafbarer Handlungen zu einer wenigstens einmonatigen Freiheitsstrafe oder einer entsprechenden Geldstrafe rechtskräftig verurteilt worden ist,“ c) „mindestens zweimal wegen Übertretung verwaltungsrechtlicher Bestimmungen, deren Übertretung mit der Tätigkeit des künftigen Gewässeraufsichtsorganes unvereinbar erscheint, bestraft wurde,“ und der Schlussteil „solange die unter a bis c genannten Strafen nicht getilgt sind.“
* § 3 Abs 2 (sinngemäß, nicht wörtlich): ‚der Nachweis der Kenntnisse entfällt bei einer Prüfung für den höheren oder gehobenen Bau- oder technischen Dienst auf dem Gebiet des Wasserbaues im Bundes- oder Landesdienst‘.
* § 7 Abs 1: „Die Bestellung einer Person als Gewässeraufsichtsorgan geht verloren: a) durch Tod, b) durch Ausscheiden aus einem Dienstverhältnis bzw. der Zugehörigkeit zu einer in § 1 Abs. 1 genannten Körperschaft oder einem Unternehmen, c) durch Rücknahme durch die Landesregierung, wenn Umstände eintreten oder bekannt werden, die einer Bestellung entgegengestanden wären.“

## Rechtsprechung

Suche im RIS nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh; Abfrage des Lesers vom 30. Dezember 2026): kein Rechtssatz zu diesem Gesetz.

## Annahmen (Lesarten)

* „Gilt insbesondere nicht“ (§ 2 Abs 2) nennt hinreichende Gründe. Das Modell macht daraus `nein`, wenn einer feststeht; andere Gründe der Vertrauenswürdigkeit bleiben eine Wertung.
* „Verbrechen“ im Sinn des § 2 Abs 2 lit a ist der Begriff des Strafgesetzbuchs; die Eingabe `verbrechen` trägt die Einordnung der Tat.
* Der Schlussteil „solange … nicht getilgt sind“ gilt für alle drei Buchstaben. Bei lit c zählt das Modell nur die Bestrafungen, die nicht getilgt sind; zwei Bestrafungen müssen beide offen sein.
* Die Unvereinbarkeit in lit c („erscheint“) ist eine Wertung der Behörde; das Modell nimmt sie als Eingabe `unvereinbar` je Bestrafung auf.
* § 7 Abs 1 nennt drei Gründe. Ob die Aufzählung abschließend ist, sagt der Text nicht (der Verzicht fehlt). Deshalb gibt die Funktion nur `ja`, wenn einer der Gründe vorliegt, und sonst `offen`, nie `nein`.
* Die Rücknahme nach lit c verlangt den eingetretenen Umstand; eine Rücknahme ohne Umstand gilt nicht als Verlustgrund.

## Geltungsbeginn

Die Bestimmungen §§ 2, 3 und 7 gelten in der gelesenen Fassung seit dem 27. Mai 1987. Für Stichtage davor liefern die Funktionen `offen`
(Vorfassung nicht gelesen).

## Nicht modelliert

* § 1: Bestellung nur auf Antrag einer der genannten Körperschaften und Unternehmen; die Eingabe `antragsberechtigt` nimmt den Antrag als Tatsache. Die Bestellung selbst ist Verfahren der Landesregierung.
* § 2 Abs 1 lit c: die körperliche und geistige Eignung (§ 3 Abs 1) ist die Wertung `eignung`; das Modell prüft sie nicht.
* § 3 Abs 1: Kenntnisnachweis nach den vier Punkten lit a bis d; die Wertung `kenntnisse` ist Eingabe.
* § 4: Angelobung nach Anlage A (Verfahren).
* § 5: Dienstausweis nach Anlage 1 (Ausstattung, keine Rechtsfolge im Modell).
* § 6: Dienstabzeichen nach Anlage 2 (Ausstattung, keine Rechtsfolge im Modell).
* @nicht-modelliert 20000991/p3/abs1: die Prüfungsgegenstände lit a bis d sind Inhalt des Kenntnisnachweises (Katalog); ob er erbracht
  ist, ist die Wertung `kenntnisse`.
* @nicht-modelliert 20000991/p7/abs2: Einziehung von Ausweis und Abzeichen nach dem Verlust.
* § 8: Kartei der Organe (Verwaltung).
* § 9 Abs 1: Verordnung des Bundesministeriums für Land- und Forstwirtschaft (organisationsrechtlich, Außerkrafttreten).
* § 9 Abs 2: Bundesbestellte Organe verloren ihre Funktion mit 30. März 1987; bei ihrer Wiederbestellung kann vom Nachweis der
  Kenntnisse abgesehen werden (Ermessen, ohne Frist). Für sie ist `kenntnisse` höchstens mit `.offen`, nicht mit `.nein` einzugeben.
* Anlage 1: Muster des Dienstausweises (Vordruck).
* Anlage 2: Muster des Dienstabzeichens (Vordruck).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 3, 7 Stmk. Gewässeraufsichtsorgane | `voraussetzungen`, `kenntnisNachweis`, `verlust`

namespace AustrianLawLean.StmkGewaesserAufsichtG

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Fassung der §§ 2, 3 und 7 (seit 27. Mai 1987). -/
def geltungsbeginn : Datum := ⟨1987, 5, 27⟩

/-- Eine rechtskräftige Verurteilung nach § 2 Abs 2 lit a und b. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Verurteilung where
  /-- Rechtskräftig verurteilt. -/
  rechtskraeftig : Bool
  /-- Lit a: wegen eines Verbrechens. -/
  verbrechen : Bool
  /-- Lit b: wegen einer Tat gegen Leib und Leben, Freiheit, fremdes Vermögen, Sittlichkeit oder gemeingefährlich. -/
  artNachLitB : Bool
  /-- Lit b: Freiheitsstrafe in ganzen Monaten (0, wenn keine verhängt wurde). -/
  freiheitsstrafeMonate : Nat
  /-- Lit b: eine entsprechende Geldstrafe statt der Freiheitsstrafe. -/
  geldstrafeEntsprechend : Bool
  /-- Die Strafe ist getilgt (Schlussteil des § 2 Abs 2). -/
  getilgt : Bool

/-- Eine Bestrafung wegen einer Übertretung nach § 2 Abs 2 lit c. -/
structure Uebertretung where
  /-- Die Übertretung ist mit der Tätigkeit als Gewässeraufsichtsorgan unvereinbar (Eingabe der Wertung „erscheint“). -/
  unvereinbar : Bool
  /-- Die Strafe ist getilgt. -/
  getilgt : Bool

/-- Ausschluss nach § 2 Abs 2 lit a oder lit b: rechtskräftig, nicht getilgt, und ein Verbrechen oder eine Tat der genannten Art mit
    wenigstens einem Monat Freiheitsstrafe oder entsprechender Geldstrafe.
    @key 20000991/p2/abs2 -/
def verurteilungAusschluss (v : Verurteilung) : Bool :=
  v.rechtskraeftig && !v.getilgt
    && (v.verbrechen || (v.artNachLitB && (decide (1 ≤ v.freiheitsstrafeMonate) || v.geldstrafeEntsprechend)))

/-- Ausschluss nach § 2 Abs 2 lit c: mindestens zwei nicht getilgte Bestrafungen wegen unvereinbarer Übertretungen.
    Lesart: der Schlussteil gilt je Bestrafung, nur die nicht getilgten zählen.
    @key 20000991/p2/abs2 -/
def uebertretungAusschluss (us : List Uebertretung) : Bool :=
  decide (2 ≤ (us.filter (fun u => u.unvereinbar && !u.getilgt)).length)

/-- Die Eingaben für eine Bewerberin oder einen Bewerber. Tatsachen sind Pflichtfelder; Wertungen haben die Voreinstellung `offen`. -/
structure Bewerber where
  /-- § 2 Abs 1 lit a: österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- § 2 Abs 1 lit b: volljährig. -/
  volljaehrig : Bool
  /-- § 2 Abs 1 lit e: Dienstverhältnis oder Zugehörigkeit zu einer Körperschaft oder einem Unternehmen nach § 1. -/
  dienstverhaeltnis : Bool
  /-- § 1: Antrag einer der dort genannten Stellen liegt vor. -/
  antragsberechtigt : Bool
  /-- § 3 Abs 2: Prüfung im Bundes- oder Landesdienst auf dem Gebiet des Wasserbaues abgelegt. -/
  baudienstPruefung : Bool
  /-- Verurteilungen nach § 2 Abs 2 lit a und b. -/
  verurteilungen : List Verurteilung
  /-- Bestrafungen wegen Übertretungen nach § 2 Abs 2 lit c. -/
  uebertretungen : List Uebertretung
  /-- § 2 Abs 1 lit c: körperliche und geistige Eignung. -/
  eignung : Wertung := offen
  /-- § 2 Abs 1 lit d: Vertrauenswürdigkeit über den Ausschluss hinaus (Gesamtwürdigung). -/
  vertrauenswuerdig : Wertung := offen
  /-- § 3 Abs 1: Kenntnisse in den vier Punkten lit a bis d. -/
  kenntnisse : Wertung := offen

/-- Ist ein Ausschluss nach § 2 Abs 2 gegeben? -/
def ausgeschlossen (b : Bewerber) : Bool :=
  b.verurteilungen.any verurteilungAusschluss || uebertretungAusschluss b.uebertretungen

/-- § 3 Abs 1 und 2: Der Kenntnisnachweis. Entfällt er wegen einer Prüfung im Wasserbau (`ja`), sonst die Wertung der Kenntnisse. 
    @key 20000991/p3/abs2 -/
def kenntnisNachweis (b : Bewerber) : Wertung :=
  if b.baudienstPruefung then ja
  else b.kenntnisse

/-- § 2 Abs 1 und 2: Ist die Person als Gewässeraufsichtsorgan bestellbar? `nein`, wenn eine Tatsache fehlt oder ein Ausschluss feststeht;
    sonst die Verknüpfung der Wertungen. `ja` heißt nur, dass diesem Satz nichts entgegensteht. Vor dem 27. Mai 1987 liefert die Funktion
    `offen`.
    @key 20000991/p2/abs1 -/
def voraussetzungen (stichtag : Datum) (b : Bewerber) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then offen
  else if !b.staatsbuerger || !b.volljaehrig || !b.dienstverhaeltnis || !b.antragsberechtigt || ausgeschlossen b then nein
  else AustrianLawLean.Grundlagen.Wertung.Wertung.und b.eignung
    (AustrianLawLean.Grundlagen.Wertung.Wertung.und b.vertrauenswuerdig (kenntnisNachweis b))

/-- § 7 Abs 1: Geht die Bestellung verloren? `ja`, wenn Tod, Ausscheiden oder eine Rücknahme vorliegt. Die Rücknahme verlangt, dass
    Umstände eingetreten sind oder bekannt werden, die einer Bestellung entgegengestanden wären (`umstandEingetreten` heißt beides).
    Sonst `offen`, weil die Aufzählung nach dem Text nicht erkennbar abschließend ist (der Verzicht fehlt). Vor dem 27. Mai 1987
    liefert die Funktion `offen`.
    @key 20000991/p7/t1
    @key 20000991/p7/lita
    @key 20000991/p7/litb
    @key 20000991/p7/litc -/
def verlust (stichtag : Datum) (tod ausgeschieden zurueckgenommen umstandEingetreten : Bool) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then offen
  else if tod || ausgeschieden || (zurueckgenommen && umstandEingetreten) then ja
  else offen

/-! ## Beispiele und Sätze -/

/-- Muster: eine rechtskräftige Verurteilung wegen eines Verbrechens, nicht getilgt. -/
def musterVerbrechen : Verurteilung :=
  { rechtskraeftig := true, verbrechen := true, artNachLitB := false, freiheitsstrafeMonate := 0,
    geldstrafeEntsprechend := false, getilgt := false }

/-- Muster: eine Bewerberin mit allen Tatsachen erfüllt, ohne Verurteilung; alle Wertungen offen. -/
def musterBewerber : Bewerber :=
  { staatsbuerger := true, volljaehrig := true, dienstverhaeltnis := true, antragsberechtigt := true,
    baudienstPruefung := false, verurteilungen := [], uebertretungen := [] }

/-- Muster: alle Wertungen `ja`. -/
def musterBewerberJa : Bewerber :=
  { musterBewerber with eignung := ja, vertrauenswuerdig := ja, kenntnisse := ja }

/-- **Beispiel (nicht leer, `nein`):** Ein nicht getilgtes Verbrechen schließt aus, auch wenn alle Wertungen `ja` sind. -/
theorem stmk_beispiel_verbrechen :
    voraussetzungen ⟨2026, 12, 31⟩ { musterBewerberJa with verurteilungen := [musterVerbrechen] } = nein := by decide

/-- **Beispiel (nicht leer, `ja`):** Alle Tatsachen erfüllt, keine Ausschlussgründe, alle Wertungen `ja`. -/
theorem stmk_beispiel_ja :
    voraussetzungen ⟨2026, 12, 31⟩ musterBewerberJa = ja := by decide

/-- **Beispiel (`offen`):** Ohne Wertungen bleibt das Ergebnis offen. -/
theorem stmk_beispiel_offen :
    voraussetzungen ⟨2026, 12, 31⟩ musterBewerber = offen := by decide

/-- **Beispiel (Tilgung):** Ist das Verbrechen getilgt, schließt es nicht aus (das Ergebnis folgt den Wertungen). -/
theorem stmk_getilgtes_verbrechen_kein_ausschluss :
    ausgeschlossen { musterBewerber with verurteilungen := [{ musterVerbrechen with getilgt := true }] } = false := by decide

/-- **Beispiel (Grenze eines Monats):** Eine Tat der Art des lit b mit null Monaten Freiheitsstrafe und ohne Geldstrafe schließt nicht aus. -/
theorem stmk_kein_monat_kein_ausschluss :
    verurteilungAusschluss { musterVerbrechen with verbrechen := false, artNachLitB := true, freiheitsstrafeMonate := 0 } = false := by decide

/-- **Beispiel (Grenze eines Monats):** Ein Monat Freiheitsstrafe genügt für lit b. -/
theorem stmk_ein_monat_ausschluss :
    verurteilungAusschluss { musterVerbrechen with verbrechen := false, artNachLitB := true, freiheitsstrafeMonate := 1 } = true := by decide

/-- **Beispiel (lit c):** Eine unvereinbare Übertretung allein genügt nicht; die Bewerberin bleibt offen. -/
theorem stmk_eine_uebertretung_kein_ausschluss :
    voraussetzungen ⟨2026, 12, 31⟩ { musterBewerber with uebertretungen := [⟨true, false⟩] } = offen := by decide

/-- **Beispiel (lit c):** Zwei nicht getilgte unvereinbare Übertretungen schließen aus. -/
theorem stmk_zwei_uebertretungen_ausschluss :
    uebertretungAusschluss [⟨true, false⟩, ⟨true, false⟩] = true := by decide

/-- **Beispiel (lit c, Schlussteil):** Ist eine von zwei Übertretungen getilgt, zählt nur die andere; der Ausschluss entfällt. -/
theorem stmk_zwei_eine_getilgt_kein_ausschluss :
    uebertretungAusschluss [⟨true, false⟩, ⟨true, true⟩] = false := by decide

/-- **Satz (Ausschluss schlägt offen):** Steht ein Ausschluss nach § 2 Abs 2 fest, ist das Ergebnis `nein`, wie offen die Wertungen sind
    (ab dem 27. Mai 1987). -/
theorem stmk_ausschluss_schlaegt_offen (d : Datum) (b : Bewerber) (hd : Datum.le geltungsbeginn d = true)
    (h : ausgeschlossen b = true) : voraussetzungen d b = nein := by
  unfold voraussetzungen
  simp [hd, h]

/-- **Beispiel (Verlust):** Der Tod beendet die Bestellung. -/
theorem stmk_verlust_tod : verlust ⟨2026, 12, 31⟩ true false false false = ja := by decide

/-- **Beispiel (Verlust):** Eine Rücknahme ohne eingetretenen Umstand ist kein Verlustgrund; das Ergebnis bleibt offen. -/
theorem stmk_verlust_zuruecknahme_ohne_umstand : verlust ⟨2026, 12, 31⟩ false false true false = offen := by decide

/-- **Beispiel (Verlust durch Ausscheiden):** Das Ausscheiden aus dem Dienstverhältnis beendet die Bestellung. -/
theorem stmk_verlust_ausscheiden : verlust ⟨2026, 12, 31⟩ false true false false = ja := by decide

/-- **Beispiel (Rücknahme mit Umstand):** Eine Rücknahme, bei der ein Umstand eingetreten ist, beendet die Bestellung. -/
theorem stmk_verlust_umstand : verlust ⟨2026, 12, 31⟩ false false true true = ja := by decide

/-- **Beispiel (Stichtag):** Vor dem 27. Mai 1987 liefert die Funktion `offen`, auch beim Tod. -/
theorem stmk_verlust_vor_1987 : verlust ⟨1987, 5, 26⟩ true false false false = offen := by decide

end AustrianLawLean.StmkGewaesserAufsichtG
