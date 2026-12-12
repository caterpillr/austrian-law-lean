import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Dienstleistungsscheckgesetz: Geltungsbereich und Entgeltgrenze (§ 1 DLSG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Dienstleistungsscheckgesetz (DLSG), BGBl. I Nr. 45/2005,
Gesetzesnummer `20004105`, § 1 (`NOR40064822`, in Kraft seit 1. Jänner 2006), § 2 Abs 3 (`NOR40210865`, in Kraft seit
1. Jänner 2020).

Zitate:
* **§ 1 Abs 1 DLSG:** „Dieses Gesetz regelt die Ansprüche und Verpflichtungen aus Arbeitsverhältnissen, die von
  arbeitsberechtigten Arbeitnehmern mit natürlichen Personen zur Erbringung von einfachen haushaltstypischen Dienstleistungen
  in deren Privathaushalten auf längstens einen Monat befristet für die Dauer des jeweiligen Arbeitseinsatzes abgeschlossen
  werden, soweit die Entgeltgrenze nach Abs. 4 nicht überschritten und die Entlohnung mit Dienstleistungsscheck vereinbart
  wird.“
* **§ 1 Abs 2 DLSG:** „Arbeitsberechtigt ist, wer zur Aufnahme einer Beschäftigung im Bundesgebiet oder im jeweiligen
  Bundesland ohne Erteilung einer Beschäftigungsbewilligung berechtigt ist.“
* **§ 1 Abs 3 DLSG:** „Befristete Arbeitsverhältnisse im Sinne des Abs. 1 können ohne zahlenmäßige Begrenzung und auch
  unmittelbar hintereinander abgeschlossen werden, ohne dass dadurch ein Arbeitsverhältnis auf unbestimmte Zeit entsteht.“
* **§ 1 Abs 4 DLSG:** „Entgeltgrenze ist die monatliche Geringfügigkeitsgrenze gemäß § 5 Abs. 2 Z 2 des Allgemeinen
  Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955. Die Entgeltgrenze gilt für sämtliche Entgelte eines Arbeitnehmers aus
  Arbeitsverhältnissen im Sinne des Abs. 1 mit einem bestimmten Arbeitgeber in einem Kalendermonat. Urlaubsersatzleistungen und
  aliquote Sonderzahlungen sind für die Entgeltgrenze nicht zu berücksichtigen.“
* **§ 2 Abs 3 Satz 2 DLSG:** „Das Entgelt hat neben dem entsprechend der jeweiligen Arbeitszeit gebührenden Stundenlohn auch eine
  Abgeltung für nicht verbrauchten Urlaub nach § 10 Urlaubsgesetz, BGBl. Nr. 390/1976, und die aliquoten Sonderzahlungen zu
  enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "Dienstleistungsscheckgesetz"` (Justiz und VwGH: 0 Treffer) und `ris.py judikatur "DLSG §1"`
(Justiz: 0 Treffer, VwGH: 3 Rechtssätze).

* **VwGH 20. 12. 2022, Ra 2021/08/0127** (ECLI:AT:VWGH:2022:RA2021080127.L05), wörtlich: „Nach § 1 Abs. 4 DLSG 2006 sind neben
  Sonderzahlungen auch Urlaubsersatzleistungen für die Entgeltgrenze - die monatliche Geringfügigkeitsgrenze nach dem ASVG -
  nicht zu berücksichtigen.“ Das bestätigt den Wortlaut (Quelle, kein Rechtsprechungssatz); es trägt `entgeltgrenze_ohne_zuschlaege`.
* **VwGH 20. 3. 2019, Ro 2018/09/0007** (ECLI:AT:VWGH:2019:RO2018090007.J01), wörtlich: „Bauarbeiten an der Außenseite eines
  Hauses - mögen sie auch in einem Garten erfolgt sein - stellen keine "einfachen haushaltstypischen Dienstleistungen in einem
  Privathaushalt" dar.“ Und: „Im Gartenbereich werden in den Materialien als haushaltstypische Tätigkeiten einfache Tätigkeiten
  wie Rasen mähen oder Laub rechen erwähnt.“ Der Rechtssatz entscheidet über die Wertung `haushaltstypisch`; das Modell
  übernimmt sie in `haushaltstypisch_bauarbeiten_aussen` als **Anwendung** (Eingabe `.nein`), nicht als allgemeine Regel.

## Befunde

* **Urlaubsersatz und Sonderzahlungen füllen die Grenze nicht (`entgeltgrenze_ohne_zuschlaege`):** Die Grenze zählt nur das
  übrige Entgelt (§ 1 Abs 4 Satz 3). Der Scheck selbst trägt aber alle drei Teile (`Scheckentgelt.wert`, § 2 Abs 3). Ein
  Entgelt kann so über der Geringfügigkeitsgrenze liegen und trotzdem im Gesetz bleiben (`beispiel_ueber_grenze_mit_zuschlaegen`).
* **Die Grenze gilt je Arbeitgeber (Rechenbeispiel `beispiel_zwei_arbeitgeber`, Zuordnung nicht modelliert):** Wer bei zwei
  Arbeitgebern je 400 Euro verdient, hat je Arbeitgeber eine Liste mit 400 Euro; beim selben Arbeitgeber wären es 800 Euro über der Grenze.
* **Die Entgelte eines Monats zählen zusammen (`entgeltgrenze_teilmenge`):** Die Eingabe `entgelteImMonat` führt alle Entgelte
  desselben Arbeitnehmers beim selben Arbeitgeber im Kalendermonat (Zuordnung zu Arbeitgeber und Monat ist Sache des Aufrufers,
  nicht modelliert; `entgelteImMonat` darf leer sein, dann gilt die Grenze als eingehalten). Liegt die Summe mehrerer Einsätze in
  der Grenze, liegt auch jede Teilmenge darin; mehrere Einsätze (§ 1 Abs 3) werden nicht einzeln geprüft.
* **Feststehend schlägt offen (`erfasst_nein_bei_feststehendem_ausschluss`):** Fehlt eine feststehende Voraussetzung, ist das
  Ergebnis `nein`, auch wenn die Wertung „haushaltstypisch“ offen ist. Das Ergebnis ist monoton in der Wertung
  (`erfasst_monoton`).
* **Die Grenze gilt inklusive (`grenze_genau`):** „nicht überschritten“ heißt: ein Entgelt genau in Höhe der Grenze ist noch
  im Gesetz, ein Cent mehr nicht mehr. Die Grenze 2026 und 2027 beträgt im Modell 551,10 Euro (`ASVG.Pflichtversicherung.grenze2026`).

## Lesarten

* **Beginn am 29. bis 31. (Annahme):** `plusMonate` klemmt auf den letzten Tag des Folgemonats; ein Beginn am 31. Jänner
  ergibt als „entsprechenden Tag“ den 28. Februar (`beispiel_befristung_monatsende`).
* **Ein Monat (Lesart):** „auf längstens einen Monat befristet“ ist ohne Rechenvorschrift. Das Modell rechnet mit
  `Grundlagen.Datum.plusMonate`: Endet das Arbeitsverhältnis spätestens am Vortag des Tages, der dem Beginn im Folgemonat
  entspricht, ist die Befristung eingehalten; endet es später als an diesem Tag, nicht; endet es genau an diesem Tag, bleibt
  es `offen` (Zählung des Beginntages als erster Tag ungeklärt). Eine Entscheidung dazu findet sich im RIS nicht (Abfragen oben).
* **Entgelte „im Sinne des Abs 1“ (Lesart):** Die Eingabe `entgelteImMonat` führt alle Entgelte desselben Arbeitnehmers beim
  selben Arbeitgeber im Kalendermonat, die ihrerseits die übrigen Merkmale des Abs 1 erfüllen; das Gesetz schreibt das so, die
  Zirkelfreiheit ist Sache des Aufrufers.

## Nicht modelliert

* Die Frage, ob eine konkrete Tätigkeit „einfach“ und „haushaltstypisch“ ist: Wertung, die der Aufrufer trifft (`.offen`, wenn
  sie nicht entschieden ist). Die RV 856 BlgNR 22. GP wurde nicht gelesen; die beiden Beispiele stehen nur über den VwGH.
* Das Hausgehilfen- und Hausangestelltengesetz und der Mindestlohntarif (§ 2 Abs 3 Satz 1), die Höhe des Stundenlohns und
  die Berechnung der Urlaubsabgeltung nach § 10 UrlG; das Modell nimmt die drei Beträge als gegeben.
* Die Aufwertung der Geringfügigkeitsgrenze ab 2028, die Zuordnung von Entgelt zu Kalendermonaten bei Einsätzen über den
  Monatswechsel, Abs 3 (keine Kettenarbeitsverträge) als eigene Aussage: `erfasst` prüft nur den einzelnen Einsatz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DLSG.Geltungsbereich

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Das Entgelt eines Arbeitseinsatzes in Cent, in den drei Teilen des § 2 Abs 3 Satz 2 DLSG: dem Stundenlohn (und allem
    übrigen Entgelt), der Abgeltung des nicht verbrauchten Urlaubs und den aliquoten Sonderzahlungen. -/
structure Scheckentgelt where
  /-- Stundenlohn für die Arbeitszeit und übrige Entgelte (§ 2 Abs 3 Satz 2, erster Teil), in Cent. -/
  uebrigesEntgelt : Nat
  /-- Abgeltung für nicht verbrauchten Urlaub nach § 10 UrlG (§ 2 Abs 3 Satz 2), in Cent. -/
  urlaubsersatz : Nat
  /-- Aliquote Sonderzahlungen (§ 2 Abs 3 Satz 2), in Cent. -/
  sonderzahlung : Nat
  deriving DecidableEq, Repr

namespace Scheckentgelt

/-- Der Wert des Dienstleistungsschecks: § 2 Abs 3 Satz 2 DLSG (alle drei Teile gehören zum Entgelt) mit § 4 Abs 2
    („Der Wert des Dienstleistungsschecks entspricht dem Entgelt“; dass dieses „Entgelt“ jenes des § 2 Abs 3 ist, ist Lesart). -/
def wert (e : Scheckentgelt) : Nat := e.uebrigesEntgelt + e.urlaubsersatz + e.sonderzahlung

/-- Das Entgelt für die Entgeltgrenze: § 1 Abs 4 Satz 3 DLSG (Urlaubsersatzleistungen und aliquote Sonderzahlungen
    zählen nicht), also nur das übrige Entgelt. -/
def fuerGrenze (e : Scheckentgelt) : Nat := e.uebrigesEntgelt

end Scheckentgelt

/-- Die Summe der für die Grenze zählenden Entgelte (§ 1 Abs 4 Satz 2 DLSG). -/
def summeFuerGrenze (es : List Scheckentgelt) : Nat := (es.map Scheckentgelt.fuerGrenze).sum

/-- § 1 Abs 4 DLSG: Ist die Entgeltgrenze (in Cent) „nicht überschritten“? Genau die Grenze ist noch zulässig. -/
def innerhalbGrenze (grenze : Nat) (es : List Scheckentgelt) : Bool := summeFuerGrenze es ≤ grenze

/-- Ein Arbeitseinsatz nach § 1 Abs 1 DLSG mit allen Merkmalen. Tatsachen sind Pflichtfelder, die Wertung hat die
    Voreinstellung `.offen`. -/
structure Einsatz where
  /-- § 1 Abs 1 und 2: Der Arbeitnehmer ist arbeitsberechtigt (Tatsache). -/
  arbeitsberechtigt : Bool
  /-- § 1 Abs 1: Der Arbeitgeber ist eine natürliche Person (Tatsache). -/
  arbeitgeberNatuerlichePerson : Bool
  /-- § 1 Abs 1: Die Dienstleistung wird im Privathaushalt des Arbeitgebers erbracht (Tatsache). -/
  imPrivathaushalt : Bool
  /-- § 1 Abs 1: die „einfachen haushaltstypischen Dienstleistungen“ (Wertung, VwGH Ro 2018/09/0007). -/
  haushaltstypisch : Wertung := .offen
  /-- Erster Arbeitstag (Beginn der Befristung). -/
  beginn : Datum
  /-- Letzter Arbeitstag (Ende der Befristung). -/
  ende : Datum
  /-- § 1 Abs 1: Die Entlohnung mit Dienstleistungsscheck ist vereinbart (Tatsache). -/
  scheckVereinbart : Bool
  /-- § 1 Abs 4 Satz 2: Alle Entgelte des Arbeitnehmers beim selben Arbeitgeber im Kalendermonat (Lesart: nur solche
      aus Arbeitsverhältnissen im Sinne des Abs 1), einschließlich dieses Einsatzes. -/
  entgelteImMonat : List Scheckentgelt

/-- § 1 Abs 1 DLSG „auf längstens einen Monat befristet“ (Lesart, siehe Dateikopf): `ja`, wenn das Ende am Vortag des
    Tages liegt, der dem Beginn im Folgemonat entspricht, oder davor; `nein`, wenn es nach diesem Tag liegt; `offen` am
    entsprechenden Tag selbst. Ein Ende vor dem Beginn ist kein Zeitraum (`offen`). -/
def hoechstensEinMonat (beginn ende : Datum) : Wertung :=
  if lt ende beginn then .offen
  else if le ende (vortag (plusMonate beginn 1)) then .ja
  else if le ende (plusMonate beginn 1) then .offen
  else .nein

/-- § 1 Abs 1 mit Abs 2 und 4 DLSG: Fällt das Arbeitsverhältnis unter das Gesetz? Dreiwertig (Kleene): Eine feststehende
    fehlende Voraussetzung ergibt `nein`, auch wenn eine Wertung offen ist. -/
def erfasst (grenze : Nat) (e : Einsatz) : Wertung :=
  Wertung.und (Wertung.ofBool e.arbeitsberechtigt)
    (Wertung.und (Wertung.ofBool e.arbeitgeberNatuerlichePerson)
      (Wertung.und (Wertung.ofBool e.imPrivathaushalt)
        (Wertung.und e.haushaltstypisch
          (Wertung.und (hoechstensEinMonat e.beginn e.ende)
            (Wertung.und (Wertung.ofBool (innerhalbGrenze grenze e.entgelteImMonat))
              (Wertung.ofBool e.scheckVereinbart))))))

/-- Die übrigen Merkmale des § 1 Abs 1 DLSG ohne die Arbeitsberechtigung (Lesart von § 10 DLSG, siehe `Pflichten`). -/
def uebrigeMerkmale (grenze : Nat) (e : Einsatz) : Wertung :=
  Wertung.und (Wertung.ofBool e.arbeitgeberNatuerlichePerson)
    (Wertung.und (Wertung.ofBool e.imPrivathaushalt)
      (Wertung.und e.haushaltstypisch
        (Wertung.und (hoechstensEinMonat e.beginn e.ende)
          (Wertung.und (Wertung.ofBool (innerhalbGrenze grenze e.entgelteImMonat))
            (Wertung.ofBool e.scheckVereinbart)))))

/-- Ausgewiesen (entfaltet): `erfasst` ist die Arbeitsberechtigung und die übrigen Merkmale. Ein nicht arbeitsberechtigter
    Arbeitnehmer ist nach § 1 Abs 1 nicht „erfasst“, kann aber nach § 10 eine Übertretung auslösen (`Pflichten.folge` mit
    `uebrigeMerkmale`). -/
theorem erfasst_eq (grenze : Nat) (e : Einsatz) :
    erfasst grenze e = Wertung.und (Wertung.ofBool e.arbeitsberechtigt) (uebrigeMerkmale grenze e) := rfl

/-- Das Ergebnis als Funktion der Wertung `haushaltstypisch` bei festen Tatsachen. -/
def erfasstMit (grenze : Nat) (e : Einsatz) (w : Wertung) : Wertung := erfasst grenze { e with haushaltstypisch := w }

/-- **Satz (Monotonie):** Entscheidet man die Wertung „haushaltstypisch“, verfeinert sich das Ergebnis
    (`Grundlagen.WertungSchnittstelle`). Exaktheit gilt nicht allgemein, weil der Monatstag in `hoechstensEinMonat` selbst
    `offen` sein kann (konstantes `offen`, siehe `Grundlagen.WertungSchnittstelle.Exakt`). -/
theorem erfasst_monoton (grenze : Nat) (e : Einsatz) : Monoton (erfasstMit grenze e) := by
  intro a b h
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h (Wertung.verfeinert_refl _))))

/-- **Satz (feststehend schlägt offen):** Ist der Arbeitnehmer nicht arbeitsberechtigt, ist das Arbeitsverhältnis nicht
    erfasst, gleich wie die Wertung „haushaltstypisch“ ausfällt, auch wenn sie offen ist (§ 1 Abs 1 und 2 DLSG). -/
theorem erfasst_nein_bei_feststehendem_ausschluss (grenze : Nat) (e : Einsatz) (h : e.arbeitsberechtigt = false) :
    erfasst grenze e = .nein := by
  simp [erfasst, h, Wertung.ofBool, Wertung.und]

/-- Ausgewiesen (entfaltet `fuerGrenze`, kein Befund über das Gesetz). **Satz (§ 1 Abs 4 Satz 3, VwGH Ra 2021/08/0127):** Urlaubsersatz und Sonderzahlungen ändern die Prüfung der
    Entgeltgrenze nicht: Ersetzt man sie in jedem Entgelt durch beliebige andere Beträge, bleibt `innerhalbGrenze` gleich. -/
theorem entgeltgrenze_ohne_zuschlaege (grenze : Nat) (es : List Scheckentgelt) (u s : Nat) :
    innerhalbGrenze grenze (es.map fun e => { e with urlaubsersatz := u, sonderzahlung := s }) =
      innerhalbGrenze grenze es := by
  have : summeFuerGrenze (es.map fun e => { e with urlaubsersatz := u, sonderzahlung := s }) = summeFuerGrenze es := by
    simp only [summeFuerGrenze, List.map_map, Function.comp_def, Scheckentgelt.fuerGrenze]
    rfl
  simp [innerhalbGrenze, this]

/-- **Satz (§ 1 Abs 4 Satz 2, Abs 3):** Liegt die Summe der Entgelte aus mehreren Einsätzen beim selben Arbeitgeber in der
    Grenze, liegt jede Teilmenge (hier: jeder der beiden Teile einer Aufteilung) in der Grenze. Umgekehrt rettet das
    Zerteilen einer überschrittenen Summe keinen Teil (Folgerung aus der Summenbildung, Ausgewiesen: entfaltet die Summe). -/
theorem entgeltgrenze_teilmenge (grenze : Nat) (xs ys : List Scheckentgelt)
    (h : innerhalbGrenze grenze (xs ++ ys) = true) :
    innerhalbGrenze grenze xs = true ∧ innerhalbGrenze grenze ys = true := by
  simp only [innerhalbGrenze, summeFuerGrenze, List.map_append, List.sum_append, decide_eq_true_eq] at h ⊢
  have h1 : (xs.map Scheckentgelt.fuerGrenze).sum ≤ grenze := by omega
  have h2 : (ys.map Scheckentgelt.fuerGrenze).sum ≤ grenze := by omega
  exact ⟨decide_eq_true h1, decide_eq_true h2⟩

/-- **Satz (§ 1 Abs 4, Grenze inklusive):** Genau 551,10 Euro (55110 Cent) übriges Entgelt sind noch in der Grenze, ein Cent mehr
    nicht mehr (Grenze 2026, `ASVG.Pflichtversicherung.grenze2026`). -/
theorem grenze_genau :
    innerhalbGrenze ASVG.Pflichtversicherung.grenze2026 [⟨55110, 0, 0⟩] = true ∧
    innerhalbGrenze ASVG.Pflichtversicherung.grenze2026 [⟨55111, 0, 0⟩] = false := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: ein Einsatz von 5. bis 20. Mai 2026 (Gartenarbeit, einfache Tätigkeit), 300 Euro Stundenlohn. -/
def musterEinsatz : Einsatz :=
  { arbeitsberechtigt := true, arbeitgeberNatuerlichePerson := true, imPrivathaushalt := true,
    haushaltstypisch := .ja, beginn := ⟨2026, 5, 5⟩, ende := ⟨2026, 5, 20⟩, scheckVereinbart := true,
    entgelteImMonat := [⟨30000, 0, 0⟩] }

/-- Ausgewiesen (Rechnung, kein Befund): Der Muster-Einsatz ist erfasst; jede einzelne Voraussetzung gegenprobiert
    ergibt `nein` (nicht arbeitsberechtigt, juristische Person, nicht im Privathaushalt, Scheck nicht vereinbart, Grenze,
    zwei Monate) oder `offen` (Wertung offen). -/
theorem beispiel_erfasst_und_gegenproben :
    erfasst ASVG.Pflichtversicherung.grenze2026 musterEinsatz = .ja ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with arbeitsberechtigt := false } = .nein ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with arbeitgeberNatuerlichePerson := false } = .nein ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with imPrivathaushalt := false } = .nein ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with scheckVereinbart := false } = .nein ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with entgelteImMonat := [⟨55111, 0, 0⟩] } = .nein ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with ende := ⟨2026, 6, 20⟩ } = .nein ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with haushaltstypisch := .offen } = .offen ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with haushaltstypisch := .nein } = .nein := by
  decide

/-- Beispiel (Grenze der Befristung, Lesart): Beginn 5. Mai 2026: Ende am 4. Juni ist `ja`, am 5. Juni `offen`, am 6. Juni
    `nein`. -/
theorem beispiel_befristung_grenzen :
    hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 4⟩ = .ja ∧
    hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 5⟩ = .offen ∧
    hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 6⟩ = .nein := by
  decide

/-- Beispiel (Monatsende, Lesart): Beginn am 31. Jänner 2026 (ein Monat endet im Modell am 28. Februar, `plusMonate` klemmt):
    Ende 27. Februar `ja`, 28. Februar `offen`, 1. März `nein`. -/
theorem beispiel_befristung_monatsende :
    hoechstensEinMonat ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ = .ja ∧
    hoechstensEinMonat ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = .offen ∧
    hoechstensEinMonat ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = .nein := by
  decide

/-- Beispiel zu `entgeltgrenze_ohne_zuschlaege`: 500 Euro Stundenlohn, 60 Euro Urlaubsersatz und 50 Euro Sonderzahlungen:
    der Scheck lautet auf 610 Euro, über der Grenze von 551,10 Euro, aber nur die 500 Euro zählen für die Grenze. -/
theorem beispiel_ueber_grenze_mit_zuschlaegen :
    Scheckentgelt.wert ⟨50000, 6000, 5000⟩ = 61000 ∧
    ASVG.Pflichtversicherung.grenze2026 < Scheckentgelt.wert ⟨50000, 6000, 5000⟩ ∧
    innerhalbGrenze ASVG.Pflichtversicherung.grenze2026 [⟨50000, 6000, 5000⟩] = true := by
  decide

/-- Beispiel: zwei Arbeitgeber, je 400 Euro im Monat, jeder allein in der Grenze; beim selben Arbeitgeber wären es 800 Euro
    (über der Grenze). -/
theorem beispiel_zwei_arbeitgeber :
    innerhalbGrenze ASVG.Pflichtversicherung.grenze2026 [⟨40000, 0, 0⟩] = true ∧
    innerhalbGrenze ASVG.Pflichtversicherung.grenze2026 [⟨40000, 0, 0⟩, ⟨40000, 0, 0⟩] = false := by
  decide

/-- Ausgewiesen (Eingabesatz: die Entscheidung `.nein` ist die Annahme). Anwendung von VwGH Ro 2018/09/0007 (J01): Bauarbeiten an der Außenseite eines Hauses sind keine einfache
    haushaltstypische Dienstleistung; mit dieser Entscheidung der Wertung ist der Einsatz nicht erfasst. -/
theorem haushaltstypisch_bauarbeiten_aussen :
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with haushaltstypisch := .nein } = .nein := by
  decide

end AustrianLawLean.DLSG.Geltungsbereich
