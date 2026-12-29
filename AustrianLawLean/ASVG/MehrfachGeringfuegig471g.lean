import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mehrfach geringfügig beschäftigt: Formalversicherung, Beginn, Beiträge und Krankengeld (§§ 471g bis 471m ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 471g
(`NOR40172564`), § 471h (`NOR40064798`), § 471i (`NOR40264376`), § 471j (`NOR12115955`), § 471k (`NOR12115956`), § 471l
(`NOR12115957`), § 471m (`NOR40201629`). Beträge in Cent.

Ergänzend gelesen: § 471f (Geltungsbereich; die persönliche Abgrenzung steht in `Pflichtversicherung`) und § 5 Abs 3
Z 1 (dort gerechnet).

Zitate:
* **§ 471h Abs 1 ASVG:** „Die Pflichtversicherung beginnt in dem Kalendermonat, in dem die Voraussetzungen hiefür erfüllt
  sind, und zwar rückwirkend mit jenem Tag, an dem in diesem Kalendermonat erstmalig eine geringfügige Beschäftigung nach
  diesem Bundesgesetz oder dem Dienstleistungsscheckgesetz aufgenommen worden ist.“
* **§ 471l Abs 2 ASVG:** „Der Anspruch auf Krankengeld ruht, solange der Versicherte auf Grund gesetzlicher oder
  vertraglicher Bestimmungen Anspruch auf Weiterleistung von mehr als 50% der Bemessungsgrundlage im Sinne des Abs. 1 vor
  dem Eintritt der Arbeitsunfähigkeit hat; besteht Anspruch auf Weiterleistung von 50% dieser Bemessungsgrundlage, so ruht
  das Krankengeld zur Hälfte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Justiz unter §§ 471g bis 471m (kein Treffer), VwGH unter §§ 471f, 471g, 471h und 471m
(Rechtssätze gelesen, die Entscheidungen nicht). VfGH nicht abgefragt.

* VwGH Ro 2025/08/0016 (26. 2. 2026) und Ro 2019/08/0011: Auf die zeitliche Lage der Tätigkeiten im Kalendermonat kommt es
  nicht an; § 5 Abs 2 stellt auf das im Monat insgesamt gebührende Entgelt ab.
* VwGH 2011/08/0229, 2011/08/0361, 2011/08/0190: Trifft eine geringfügige Beschäftigung mit einer vollversicherten
  zusammen, ist § 471f nicht anzuwenden und damit auch § 471h nicht. Hier verlangt `mehrfachVoraussetzungen` daher,
  dass jede Beschäftigung für sich geringfügig ist, auch nach § 5 Abs 3 Z 1.
* VwGH 2000/08/0185: Überschreiten zwei oder mehrere geringfügige Beschäftigungen zusammen die Grenze, sind sie alle
  vollversicherungspflichtig (zum Stand nach dem ASRÄG 1997).
* VwGH 2001/08/0191 (Sonderzahlungen bei Teilversicherung) betrifft die Beitragsgrundlagen, nicht diese Funktionen.

## Befunde

* **Krankengeld ruht nach der Summe (`asvg_b19_kg_ruhen_summe`):** Zahlt ein Dienstgeber voll weiter, der allein mehr als
  die Hälfte der gesamten Entgelte zahlt, ruht das Krankengeld ganz, obwohl der andere nichts zahlt.

## Annahmen und Lesarten

* Die Grenze ist das Monatsentgelt nach § 5 Abs 2 (`Pflichtversicherung.grenze2026`, `grenze2027`: 551,10 Euro). Ein
  Entgelt genau an der Grenze ist geringfügig, die Summe muss darüber liegen (§§ 471f, 5 Abs 2). Ob sie im Durchschnitt
  ‚voraussichtlich‘ überschritten wird (§ 471g), ist eine Wertung.
* Die Entgelte sind die im Kalendermonat gebührenden (§ 5 Abs 2): Beginnt ein Job im Monat, zählt der Teilbetrag.
* § 471h Abs 1 nennt den Tag der ersten Aufnahme in dem Monat. Wurde in dem Monat keine Beschäftigung aufgenommen
  (beide laufen schon), sagt der Text den Tag nicht: offen.
* § 471g Z 1 nennt keinen Wirkungstag des Widerrufs; hier endet die Versicherung am Tag des Widerrufs.
* § 471g Schlussteil Satz 2: ‚Ablauf des ersten Kalendermonates‘ ist der erste der beiden aufeinander folgenden Monate
  ohne eingelösten Scheck. Die Gegenlesart (erster Monat nach beiden) ließe die Versicherung länger bestehen.
* Die Enden nach § 21 Abs 2 sind hier Eingabe (`Formalversicherung21.formalEnde` rechnet sie).
* § 471j Schlussteil: Sind die Z 1 und die Z 2 auf verschiedene Zweige gerichtet (Vollversicherung bei den Arbeitern,
  alle geringfügigen des Jahres bei den Angestellten), ist offen.

## Geltung

Die Fassungen gelten laut RIS in dieser Gestalt ab 2019 (§ 471g), ab 2006 (§ 471h) und ab 1998 (§§ 471j bis 471l); die
Vorfassungen sind nicht gelesen. Die Grenzen 2026 und 2027 stehen im Modul Pflichtversicherung.

## Mutation

Vertauschte Konjunktionsglieder sind gleichwertig. Überlebt: die vertauschten Argumente in `formalEnde` (das frühere
zweier Daten ist von der Reihenfolge unabhängig, also gleichwertig; damit hat `formalEnde` keinen weiteren brechenden
Mutanten, die Beispiele prüfen alle drei Endegründe). `asvg_b19_ende` und `job`, `letzterTag`, `ende`,
`bemessungsgrundlage` haben keine gültigen Mutanten.

## Nicht modelliert

* @nicht-modelliert 10008147/p471g/t1/satz2: Einleitung des Verweises auf § 21 Abs 2 und 3 (die Z 1 ist gerechnet, § 21 steht in `Formalversicherung21`).
* @nicht-modelliert 10008147/p471g/z2: Gleichstellung der Formalversicherung mit der Pflichtversicherung dieses Abschnitts; die Rechtsfolgen stehen bei den einzelnen Leistungen.
* @nicht-modelliert 10008147/p471g/s1/satz1: Die Mitteilung steht einer Meldung nach § 56 gleich.
* @nicht-modelliert 10008147/p471i/t1: Zuständigkeit der Österreichischen Gesundheitskasse für die Krankenversicherung (Organisation).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 471g bis 471m ASVG, VwGH Ro 2025/08/0016 | `asvg_b19_beginn_mehrfach`, `asvg_b19_kg_ruhen_summe`, `asvg_b19_dls_ende`

namespace AustrianLawLean.ASVG.MehrfachGeringfuegig471g

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ASVG.Pflichtversicherung (grenze2026 grenze2027 Beschaeftigung geringfuegig)
open AustrianLawLean.ASVG.Krankengeld (Ruhen)

/-- Ein Dienstverhältnis mit diesem Monatsentgelt in Cent, ohne Sonderfall. -/
def job (entgelt : Nat) : Beschaeftigung := { art := .dienstnehmer, entgelt := entgelt }

/-- § 471f mit § 5 Abs 2 und 3 Z 1: Jede Beschäftigung des Monats ist für sich geringfügig
    (`Pflichtversicherung.geringfuegig`, also nicht bloß wegen Beginn, Ende, Unterbrechung oder Kurzarbeit unter der
    Grenze), und die gebührenden Entgelte liegen zusammen darüber. Beschäftigungen mit einer anderen Ausnahme zählen
    nicht. Damit sind es notwendig mindestens zwei (`asvg_b19_eine_reicht_nie`). -/
def mehrfachVoraussetzungen (grenze : Nat) (jobs : List Beschaeftigung) : Bool :=
  let zaehlend := jobs.filter (fun b => !b.sonstigeAusnahme)
  zaehlend.all (fun b => geringfuegig grenze b 0) && decide (grenze < (zaehlend.map (·.entgelt)).sum)

theorem asvg_b19_voraussetzungen :
    mehrfachVoraussetzungen grenze2026 [job 27555, job 27556] = true ∧
    mehrfachVoraussetzungen grenze2026 [job 27555, job 27555] = false ∧
    mehrfachVoraussetzungen grenze2027 [job 55110, job 1] = true ∧
    mehrfachVoraussetzungen grenze2027 [job 55111, job 10000] = false ∧
    mehrfachVoraussetzungen grenze2027 [job 60000] = false ∧
    mehrfachVoraussetzungen grenze2026 [job 40000, { job 20000 with nurTeilmonatOderKurzarbeit := true }] = false ∧
    mehrfachVoraussetzungen grenze2026 [job 40000, { job 20000 with sonstigeAusnahme := true }] = false := by decide

/-- Eine einzige Beschäftigung erfüllt die Voraussetzungen nie, gleich wie hoch die Grenze ist. -/
theorem asvg_b19_eine_reicht_nie (grenze : Nat) (b : Beschaeftigung) :
    mehrfachVoraussetzungen grenze [b] = false := by
  cases hs : b.sonstigeAusnahme
  · by_cases h : b.entgelt ≤ grenze
    · have h' : ¬ grenze < b.entgelt := by omega
      simp [mehrfachVoraussetzungen, hs, h']
    · simp [mehrfachVoraussetzungen, geringfuegig, hs, h]
  · simp [mehrfachVoraussetzungen, hs]

/-- § 471g Satz 1: Besondere Formalversicherung, wenn eine nicht vollversicherte Person dem Träger glaubhaft
    mitgeteilt hat, dass ihre Beitragsgrundlagen aus mehreren geringfügigen Beschäftigungen die Grenze im
    Durchschnitt voraussichtlich übersteigen, und Beiträge entrichtet wurden. Beginn: die Zeit, für die erstmals
    Beiträge entrichtet wurden (`some (some t)`).
    @key 10008147/p471g/t1/satz1 -/
def formalBeginn (nichtVollversichert : Bool) (glaubhaftMitgeteilt : Wertung)
    (erstmalsEntrichtetFuer : Option Datum) : Option (Option Datum) :=
  if !nichtVollversichert then some none
  else match erstmalsEntrichtetFuer with
    | none => some none
    | some t => match glaubhaftMitgeteilt with
      | .ja => some (some t)
      | .nein => some none
      | .offen => none

theorem asvg_b19_formal_beginn :
    formalBeginn true .ja (some ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 1⟩) ∧
    formalBeginn false .ja (some ⟨2026, 3, 1⟩) = some none ∧
    formalBeginn true .ja none = some none ∧
    formalBeginn true .nein (some ⟨2026, 3, 1⟩) = some none ∧
    formalBeginn true .offen (some ⟨2026, 3, 1⟩) = none := by decide

/-- Der letzte Tag des Kalendermonats. -/
def letzterTag (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 471g Schlussteil Satz 2: Bei Entlohnung mit Dienstleistungsscheck endet die Formalversicherung mit
    Ablauf des ersten Monats, wenn in zwei aufeinander folgenden Monaten kein Scheck eingelöst wird.
    @key 10008147/p471g/s1/satz2 -/
def dlsEnde (keinScheckErstenMonat keinScheckFolgemonat : Bool) (ersterMonat : Datum) : Option Datum :=
  if keinScheckErstenMonat && keinScheckFolgemonat then some (letzterTag ersterMonat) else none

/-- Der frühere zweier Enden. -/
def frueher : Option Datum → Option Datum → Option Datum
  | none, b => b
  | a, none => a
  | some a, some b => some (if a.lt b then a else b)

/-- § 471g Satz 2 Z 1 mit § 21 Abs 2: Das Ende ist das früheste aus dem Ende nach § 21 Abs 2 (Eingabe), dem
    Widerruf der Mitteilung und dem Ende wegen ausbleibender Dienstleistungsschecks; `none`: noch kein Ende.
    @key 10008147/p471g/z1 -/
def formalEnde (nach21 widerruf dls : Option Datum) : Option Datum :=
  frueher nach21 (frueher widerruf dls)

/-- **Die Formalversicherung endet beim Dienstleistungsscheck erst, wenn zwei Monate ohne Scheck aufeinander
    folgen**, dann rückwirkend mit Ablauf des ersten (auch im Februar). -/
theorem asvg_b19_dls_ende :
    dlsEnde true true ⟨2027, 2, 1⟩ = some ⟨2027, 2, 28⟩ ∧ dlsEnde true false ⟨2027, 2, 1⟩ = none ∧
    dlsEnde false true ⟨2027, 2, 1⟩ = none ∧
    formalEnde none none none = none ∧
    formalEnde (some ⟨2027, 5, 1⟩) (some ⟨2027, 4, 1⟩) none = some ⟨2027, 4, 1⟩ ∧
    formalEnde (some ⟨2027, 3, 1⟩) (some ⟨2027, 4, 1⟩) (dlsEnde true true ⟨2027, 6, 1⟩) = some ⟨2027, 3, 1⟩ ∧
    formalEnde none none (dlsEnde true true ⟨2027, 6, 1⟩) = some ⟨2027, 6, 30⟩ := by decide

/-- Ergebnis zum Beginn der Pflichtversicherung. -/
inductive Beginn where
  /-- Die Voraussetzungen der besonderen Pflichtversicherung liegen nicht vor. -/
  | keine
  /-- Sie beginnt rückwirkend mit diesem Tag. -/
  | ab (tag : Datum)
  /-- Der Text sagt den Tag nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 471h Abs 1: Beginn der Pflichtversicherung im Kalendermonat, in dem die Voraussetzungen erfüllt sind,
    mit dem Tag der ersten geringfügigen Beschäftigungsaufnahme in diesem Monat.
    @key 10008147/p471h/abs1 -/
def beginn (grenze : Nat) (jobsDesMonats : List Beschaeftigung) (ersteAufnahmeImMonat : Option Datum) : Beginn :=
  if !mehrfachVoraussetzungen grenze jobsDesMonats then .keine
  else match ersteAufnahmeImMonat with
    | some t => .ab t
    | none => .offen

/-- **Zwei Geringfügige über der Grenze sind rückwirkend ab der ersten Aufnahme im Monat versichert.** -/
theorem asvg_b19_beginn_mehrfach :
    beginn grenze2026 [job 40000, job 20000] (some ⟨2026, 3, 16⟩) = .ab ⟨2026, 3, 16⟩ ∧
    beginn grenze2026 [job 30000, job 15000] (some ⟨2026, 3, 16⟩) = .keine ∧
    beginn grenze2026 [job 30000, job 30000] none = .offen := by decide

/-- § 471h Abs 2: Die Pflichtversicherung endet mit Ablauf des Monats, in dem die Voraussetzungen wegfallen.
    @key 10008147/p471h/abs2 -/
def ende (wegfallAm : Datum) : Datum := letzterTag wegfallAm

theorem asvg_b19_ende :
    ende ⟨2028, 2, 3⟩ = ⟨2028, 2, 29⟩ ∧ ende ⟨2026, 12, 31⟩ = ⟨2026, 12, 31⟩ := by decide

/-- Zweig der Pensionsversicherung. -/
inductive Zweig where
  | arbeiter
  | angestellte
  | knappschaft
  deriving DecidableEq, Repr

/-- § 471j: Arbeiter, außer die Person gehört auf Grund der Vollversicherung (Hauptberuf) oder aller
    geringfügigen Beschäftigungen des ganzen Kalenderjahres zu den Angestellten oder zur Knappschaft.
    Erste Eingabe: Zweig des Hauptberufs, `none` ohne Vollversicherung; zweite: Zweig aller geringfügigen
    Beschäftigungen des ganzen Jahres, wenn er einheitlich ist. Ergebnis `none`: offen.
    @key 10008147/p471j/t1/satz1, p471j/z1, p471j/z2, p471j/s1 -/
def pvZweig (vollversicherung jahresZweig : Option Zweig) : Option Zweig :=
  match vollversicherung, jahresZweig with
  | some .angestellte, _ => some .angestellte
  | some .knappschaft, _ => some .knappschaft
  | some .arbeiter, some .angestellte => none
  | some .arbeiter, some .knappschaft => none
  | _, some .angestellte => some .angestellte
  | _, some .knappschaft => some .knappschaft
  | _, _ => some .arbeiter

theorem asvg_b19_zweig :
    pvZweig none none = some .arbeiter ∧ pvZweig none (some .angestellte) = some .angestellte ∧
    pvZweig none (some .knappschaft) = some .knappschaft ∧ pvZweig (some .angestellte) none = some .angestellte ∧
    pvZweig (some .knappschaft) (some .arbeiter) = some .knappschaft ∧
    pvZweig (some .arbeiter) none = some .arbeiter ∧ pvZweig (some .arbeiter) (some .angestellte) = none ∧
    pvZweig (some .arbeiter) (some .knappschaft) = none := by decide

/-- Beitragsgrundlage nach § 471k: festgestellt, oder bis dahin nur eine Untergrenze. -/
inductive Grundlage where
  | festgestellt (betrag : Nat)
  /-- Vorläufig zumindest dieser Betrag; er kann höher sein. -/
  | vorlaeufigMindestens (betrag : Nat)
  deriving DecidableEq, Repr

/-- § 471k: Solange die Beitragsgrundlage nicht festgestellt werden kann, gilt vorläufig zumindest der Betrag
    nach § 5 Abs 2; nie höher als die Höchstbeitragsgrundlage nach § 45 (je Monat).
    @key 10008147/p471k/t1/satz1, p471k/t1/satz2 -/
def beitragsgrundlage (grenze hbg : Nat) : Option Nat → Grundlage
  | none => .vorlaeufigMindestens (min grenze hbg)
  | some b => .festgestellt (min b hbg)

theorem asvg_b19_beitragsgrundlage :
    beitragsgrundlage grenze2026 693000 none = .vorlaeufigMindestens 55110 ∧
    beitragsgrundlage grenze2026 693000 (some 700000) = .festgestellt 693000 ∧
    beitragsgrundlage grenze2026 693000 (some 693000) = .festgestellt 693000 ∧
    beitragsgrundlage grenze2026 693000 (some 100000) = .festgestellt 100000 := by decide

/-- § 471l Abs 1: Bemessungsgrundlage für Barleistungen bei Krankheit: die Summe der Entgelte aus allen die
    Pflichtversicherung begründenden Beschäftigungen nach diesem Abschnitt.
    @key 10008147/p471l/abs1 -/
def bemessungsgrundlage (entgelte : List Nat) : Nat := entgelte.sum

/-- § 471l Abs 2: Ruhen des Krankengeldes nach dem Anspruch auf Weiterleistung (in Cent) im Verhältnis zur
    Bemessungsgrundlage aller Beschäftigungen: über die Hälfte ganz, genau die Hälfte zur Hälfte.
    @key 10008147/p471l/abs2 -/
def krankengeldRuhen (entgelte : List Nat) (weiterleistung : Nat) : Ruhen :=
  if bemessungsgrundlage entgelte < 2 * weiterleistung then .ganz
  else if 2 * weiterleistung = bemessungsgrundlage entgelte then .zurHaelfte
  else .nein

/-- **Es zählt die Summe**: 30 000 und 50 000 Cent; zahlt der zweite Dienstgeber voll weiter, ruht das
    Krankengeld ganz; bei genau der Hälfte zur Hälfte. -/
theorem asvg_b19_kg_ruhen_summe :
    krankengeldRuhen [30000, 50000] 50000 = .ganz ∧ krankengeldRuhen [40000, 40000] 40000 = .zurHaelfte ∧
    krankengeldRuhen [40000, 40000] 40001 = .ganz ∧ krankengeldRuhen [40000, 40000] 39999 = .nein ∧
    krankengeldRuhen [30000, 50000] 30000 = .nein := by decide

/-- Gleiche Schwellen wie § 143 Abs 1 Z 3 für ganze Prozentsätze (Prozentsätze von 100). -/
theorem asvg_b19_ruhen_wie_143 :
    ∀ p : Fin 101, krankengeldRuhen [100] p.val = AustrianLawLean.ASVG.Krankengeld.ruhen p.val := by decide

/-- § 471m: Bei Personen nach dem Dienstleistungsscheckgesetz, deren Entgelt die Grenze überschreitet, schreibt
    der Krankenversicherungsträger die Beiträge auf Grund der Schecks vor. Über andere Fälle sagt der Paragraph
    nichts.
    @key 10008147/p471m/t1 -/
def beitraegeVorzuschreiben (dienstleistungsscheck : Bool) (grenze entgelt : Nat) : Wertung :=
  if dienstleistungsscheck && decide (grenze < entgelt) then .ja else .offen

theorem asvg_b19_dls_vorschreibung :
    beitraegeVorzuschreiben true grenze2026 55111 = .ja ∧ beitraegeVorzuschreiben true grenze2026 55110 = .offen ∧
    beitraegeVorzuschreiben false grenze2026 60000 = .offen := by decide

end AustrianLawLean.ASVG.MehrfachGeringfuegig471g
