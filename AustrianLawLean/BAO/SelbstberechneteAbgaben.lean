import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BierStG.Steuer
import AustrianLawLean.DigiStG.Steuer
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VersStG.Steuerschuld
import AustrianLawLean.WerbeAbgG.Abgabe

/-! # Bier-, Versicherungs-, Werbe- und Digitalsteuer: Antrag, Sondervorauszahlung und Zahlungstermin

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, BierStG 2022 § 3 (NOR40240562), VersStG 1953 § 8 (NOR40218888; Wechsel der Fassung nach § 12 NOR40282716), WerbeAbgG 2000 § 4 (NOR40218376), DiStG 2020 § 3 (NOR40218642), § 5 (NOR40224234), BAO § 108 (NOR12043881), § 204 (NOR40246305), § 210 (NOR40013957).

§ 3 Abs 7 Satz 2 BierStG: „Der Antrag auf Erstattung ist nur für volle Kalenderjahre zulässig und bei sonstigem Verlust des Anspruchs bis zum Ablauf des Kalenderjahres, das dem Kalenderjahr folgt, in dem die Steuerschuld entstanden ist, zu stellen.“

§ 4 Abs 1 WerbeAbgG: „Der Abgabenschuldner hat die Abgabe selbst zu berechnen und bis zum 15. des zweitfolgenden Monats nach Entstehen des Abgabenanspruches zu entrichten, sobald die Summe der abgabepflichtigen Entgelte im Veranlagungszeitraum 10 000 Euro erreicht.“

## Was das Modul rechnet

* Die Erstattung der Biersteuer-Differenz für kleine unabhängige Brauereien (`Biererstattung.differenz`): den Betrag, wenn alle Voraussetzungen des § 3 Abs 7 und 8 erfüllt sind, sonst die Liste der Mängel. Die Steuerhöhe selbst kommt aus `BierStG.Steuer`.
* Die Sondervorauszahlung der Versicherungssteuer nach § 8 Abs 1a (`Versicherungstermin.voraus`), mit der Rundung als Eingabe.
* Den Zahlungstermin der Werbeabgabe und der Digitalsteuer (`Werbungstermine.zahlung`) und die Vorleistungen anderer Onlinewerbeleister nach § 3 Abs 1 Satz 2 DiStG.

Alle Fristen laufen über `BAO.Fristen` (§ 108 und § 210 Abs 3 BAO nennen dieselben freien Tage); der Kalender und die Jahre, für die er vollständig ist, sind Eingabe. Wo der Kalender ein Jahr nicht kennt, gibt das Modul kein Datum aus.

## Spannungen

**Rundung der Sondervorauszahlung: kaufmännisch runden oder abschneiden.** § 8 Abs 1a VersStG verlangt ‚ein Zwölftel‘ der Summe der letzten zwölf Anmeldungszeiträume, und § 204 Abs 2 mit Abs 1 Satz 2 BAO rundet eine selbstberechnete Abgabe kaufmännisch auf volle Cent (unter 0,5 Cent ab, ab 0,5 Cent auf). Das bestehende Modul `VersStG.Steuerschuld.sondervorauszahlung` schneidet dagegen die Bruchteile ab (‚Lesart 3‘ dort). Beide Sichten stehen hier nebeneinander: `Versicherungstermin.zwoelftel` hat die Rundung als Eingabe (`Rundung`), und `Versicherungstermin.abgeschnitten_wie_steuerschuld` hält fest, dass die abschneidende Lesart genau das Grundmodul ist. Bei 1 206 Cent Jahressumme ergibt das kaufmännische Runden 101 Cent, das Abschneiden 100 Cent (`Versicherungstermin.rundungsspannung`); der Unterschied beträgt höchstens einen Cent. Das Grundmodul bleibt unverändert.

**Lesart: Freigrenze oder Freibetrag bei der Werbeabgabe.** § 4 Abs 4 Satz 1 WerbeAbgG befreit die Werbeleistungen, ‚solange‘ die Summe 10 000 Euro nicht erreicht. Ob die ganze Summe steuerbar wird, sobald die Grenze erreicht ist (Freigrenze), oder nur der übersteigende Teil (Freibetrag), sagt der Wortlaut nicht. `WerbeAbgG.Abgabe.abgabeJahr` rechnet nur mit der Freigrenze; der Zahlungstermin hängt in beiden Lesarten am Erreichen der Grenze und fällt nur dann auseinander, wenn die Summe genau 10 000 Euro beträgt (`Werbungstermine.lesarten_nur_an_der_grenze`). Die Lesart ist deshalb Eingabe von `Werbungstermine.zahlung`.

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Befunde

* **Lesart** (`Versicherungstermin.voraus`) — VersStG § 8 Abs 1a und BAO § 204 Abs 2. Die Rundung der Sondervorauszahlung ist Eingabe: kaufmännisch gerundet ergibt 1 206 Cent 101 Cent, abgeschnitten wie in `VersStG.Steuerschuld.sondervorauszahlung` 100 Cent. Welche Rundung gilt, entscheidet das Modell nicht.
* **Annahme** (`Versicherungstermin.voraus`) — Das Modell rechnet nur die Fassung bis 2027 (Abs 1a); ab 1. Jänner 2028 steht die Sondervorauszahlung in § 8 Abs 3 mit anderem Wortlaut (`andereFassung`). Dass Abs 1a ab 2012 besteht, wurde an den RIS-Fassungen von 2012, 2020 und 2024 geprüft; der Wortlaut dazwischen wurde nicht Wort für Wort verglichen. Der Fiskalvertreter wird wie der Bevollmächtigte behandelt.
* **Annahme** (`Biererstattung.antragsende`) — BAO §§ 108 und 210. Der 31. Dezember als letzter Antragstag verschiebt sich nach § 108 Abs 3 BAO, wenn er auf einen Samstag, Sonntag oder Feiertag fällt. Dass diese Regel für die Verlustfrist ‚bei sonstigem Verlust‘ gilt, ist hier angenommen und nicht durch Rechtsprechung belegt.
* **Annahme** (`Biererstattung.differenz`) — Fehlende Unterlagen (§ 3 Abs 8 Satz 2) sind ein Mangel, der nach § 85 Abs 2 BAO behebbar sein kann; das Modul meldet den Mangel, entscheidet aber nicht über die Ablehnung. Die Verlustfrist ist dagegen nicht behebbar.
* **Annahme** (`Werbungstermine.zahlung`) — Die Entgelte sind den Monaten schon zugeordnet. Das Modul schließt nicht auf die Nachholung früherer Monate, wenn die Grenze erst im laufenden Monat erreicht wird. Die Fassungen des § 4 WerbeAbgG und des § 5 DiStG gelten ab 2020 (`ersteFassung`); davor ist das Ergebnis `andereFassung`.
* **Lesart** (`Werbungstermine.externe`) — DiStG § 3 Abs 1 Satz 2. Ob ein anderer Anbieter ein Onlinewerbeleister ist, hängt von der Bezugsgröße der Inlandsschwelle ab (nach Abzug der Vorleistungen oder brutto). Das Ergebnis zeigt beide Summen, wenn die Lesarten auseinanderfallen.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 139 Mutanten, 117 gültig, 112 getötet, 5 überlebt, 22 ungültig (Fehler in einer Definition).
* Die 5 Überlebenden sind gleichwertig oder betreffen nur Testdaten: das Vertauschen von Liter und Grad in `erstattungHc` (die Steuer ist ein Produkt, `liter * grad`), die Obergrenze 2028 statt 2027 im privaten Beispiel `jahre` (der 31. Dezember 2028 ist ein Sonntag, das Antragsende läge 2029 und bleibt ‚unbekannt‘), das Jahr 2025 statt 2026 und je ein einzelnes `true` für die Novemberzahlung in der privaten Hilfsfunktion `probe` (das Jahr liegt in derselben Fassung, die Entfallbedingung verlangt beides).
* Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine.

## Nicht modelliert

* Die Bestellung eines Fiskalvertreters, die automatische Einordnung von Kampagnen, die Entscheidung über negative Jahressummen und die Anrechnung der Sondervorauszahlung auf den Anmeldungszeitraum November.
* Das Verfahren der Erstattung (Bescheid, Mängelbehebung, Rechtsmittel) und die Steuerhöhe der Biersteuer, der Versicherungssteuer, der Werbeabgabe und der Digitalsteuer selbst: Sie kommen aus den Grundmodulen und sind hier Eingabe.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004874/p3/abs1: Der Steuersatz je Hektoliter und Grad Plato wird nicht hier, sondern in `BierStG.Steuer` gerechnet; hier ist er nur über die Erstattungshöhe eingebunden.
@nicht-modelliert 10004874/p3/abs2/satz1: Der Stammwürzegehalt ist Eingabe (Zehntelgrad Plato der Charge).
@nicht-modelliert 10004874/p3/abs2/satz2: Die Rundung auf ganze Grad liegt in `BierStG.Steuer` (`ganzeGrad`).
@nicht-modelliert 10004874/p3/abs3/satz1: Die Ermäßigung für kleine unabhängige Brauereien wird in `BierStG.Steuer` gerechnet; hier fließt sie über die Erstattungshöhe ein.
@nicht-modelliert 10004874/p3/abs3/z1: Die Staffel nach der Gesamtjahreserzeugung liegt in `BierStG.Steuer`.
@nicht-modelliert 10004874/p3/abs3/z2: Die Staffel nach der Gesamtjahreserzeugung liegt in `BierStG.Steuer`.
@nicht-modelliert 10004874/p3/abs3/z3: Die Staffel nach der Gesamtjahreserzeugung liegt in `BierStG.Steuer`.
@nicht-modelliert 10004874/p3/abs3/z4: Die Staffel nach der Gesamtjahreserzeugung liegt in `BierStG.Steuer`.
@nicht-modelliert 10004874/p3/abs3/s1/satz1: Der Prozentsatz wird in `BierStG.Steuer` gerechnet.
@nicht-modelliert 10004874/p3/abs3/s1/satz2: Dass die Ermäßigung nur über die Erstattung kommt, ist der Anlass dieses Moduls; gerechnet wird die Erstattung (§ 3 Abs 7).
@nicht-modelliert 10004874/p3/abs4: Die Gesamtjahreserzeugung ist Eingabe der Brauerei (Berechnung in `BierStG.Steuer.gesamtjahreserzeugung`).
@nicht-modelliert 10004874/p3/abs5/satz1: Ob eine Brauerei klein und unabhängig ist, entscheidet `BierStG.Steuer.kleineUnabhaengigeBrauerei`.
@nicht-modelliert 10004874/p3/abs5/satz2: Die Unschädlichkeit der Lizenzherstellung entscheidet `BierStG.Steuer.kleineUnabhaengigeBrauerei`.
@nicht-modelliert 10004874/p3/abs6: Die Zusammenrechnung abhängiger Brauereien ist Eingabe (Gesamtjahreserzeugung der Brauerei).
@nicht-modelliert 10004874/p3/abs9: Die Verordnungsermächtigung ist keine Rechenregel.
@nicht-modelliert 10003834/p12/abs1: Inkrafttreten und Übergang, kein Gegenstand dieses Moduls (Wechsel der Fassung der §§ 7 bis 9: Abs 3 Z 36).
@nicht-modelliert 10003834/p12/abs2: Inkrafttreten und Übergang, kein Gegenstand dieses Moduls.
@nicht-modelliert 10003834/p12/abs4: Inkrafttreten und Übergang, kein Gegenstand dieses Moduls.
@nicht-modelliert 10003834/p8/abs1/satz1: Die monatliche Selbstberechnung ist ein eigener Anmeldungszeitraum; dieses Modul rechnet nur die Sondervorauszahlung.
@nicht-modelliert 10003834/p8/abs1/satz2: Der wahrscheinliche Prämienverlauf betrifft die monatliche Selbstberechnung.
@nicht-modelliert 10003834/p8/abs1/satz3: Die Ein-Prozent-Grenze für den Säumniszuschlag liegt in `VersStG.Steuerschuld` (Abweichungsregel).
@nicht-modelliert 10003834/p8/abs1/satz4: Die Entrichtung der monatlichen Steuer am Fälligkeitstag ist nicht Teil der Sondervorauszahlung.
@nicht-modelliert 10003834/p8/abs2: Die Jahressteuererklärung ist ein eigenes Verfahren.
@nicht-modelliert 10003834/p8/abs3: Die Steuererklärung des Versicherungsnehmers ist ein eigenes Verfahren.
@nicht-modelliert 10003834/p8/abs4: Die Fälligkeit festgesetzter Steuer ist kein Teil der Selbstberechnung.
@nicht-modelliert 10003834/p8/abs5: Die Steuer nach der Versicherungssumme ist eine eigene Berechnungsart.
@nicht-modelliert 10003834/p8/abs6/satz1: Aufzeichnungspflichten sind Verfahren, keine Rechenregel.
@nicht-modelliert 10003834/p8/abs6/satz2: Aufzeichnungspflichten sind Verfahren, keine Rechenregel.
@nicht-modelliert 10003834/p8/abs6/satz3: Das Verzeichnis ausländischer Versicherer ist ein Verfahren.
@nicht-modelliert 10003834/p8/abs6/satz4: Das Verzeichnis ausländischer Versicherer ist ein Verfahren.
@nicht-modelliert 20000689/p4/abs2: Nur die Selbstberechnung ist modelliert; die Fälligkeit festgesetzter Abgabe ist gleich, das Festsetzungsverfahren ist ein eigenes Verfahren.
@nicht-modelliert 20000689/p4/abs3/satz1: Die Veranlagung ist ein eigenes Verfahren.
@nicht-modelliert 20000689/p4/abs3/satz2: Die Jahresabgabenerklärung ist ein eigenes Verfahren.
@nicht-modelliert 20000689/p4/abs3/satz3: Der Inhalt der Jahresabgabenerklärung ist kein Rechenschritt.
@nicht-modelliert 20000689/p4/abs4/satz2: Die Pflicht zur Jahresabgabenerklärung ist ein eigenes Verfahren.
@nicht-modelliert 20000689/p4/abs5: Die Zuständigkeit des Finanzamts ist keine Rechenregel.
@nicht-modelliert 20010780/p3/abs1/satz1: Die Bemessungsgrundlage der Digitalsteuer wird in `DigiStG.Steuer` gerechnet.
@nicht-modelliert 20010780/p3/abs2: Der Steuersatz von 5 % wird in `DigiStG.Steuer` gerechnet.
@nicht-modelliert 20010780/p5/abs2: Nur die Selbstberechnung ist modelliert; die Fälligkeit festgesetzter Steuer ist gleich, das Festsetzungsverfahren ist ein eigenes Verfahren.
@nicht-modelliert 20010780/p5/abs3/satz1: Die Jahressteuererklärung ist ein eigenes Verfahren.
@nicht-modelliert 20010780/p5/abs3/satz2: Der Inhalt der Jahressteuererklärung ist kein Rechenschritt.
@nicht-modelliert 20010780/p5/abs4: Die Zuständigkeit des Finanzamts ist keine Rechenregel.
@nicht-modelliert 20010780/p5/abs5/satz1: Die Verordnungsermächtigung ist keine Rechenregel.
@nicht-modelliert 20010780/p5/abs5/satz2: Die Verordnungsermächtigung ist keine Rechenregel.
-/
-- Modultabelle: Bier-, Versicherungs-, Werbe- und Digitalsteuer | `betrag_nur_wenn_voraussetzungen`, `fristversaeumt_ist_mangel`, `mangel_leer_gdw`, `abgeschnitten_wie_steuerschuld`, `zwoelftel_hoechstens_ein_cent`, `entfall_bei_novemberzahlung`, `betrag_nur_mit_zwoelf_monaten`, `lesarten_nur_an_der_grenze`, `unter_grenze_nur_klassisch`, `externe_uneins_nur_bei_verschiedenen_lesarten`

namespace AustrianLawLean.BAO.SelbstberechneteAbgaben

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender)

/-- Die Jahre, für die der Aufrufer die freien Tage im Kalender vollständig angegeben hat. Außerhalb liefert `verschoben` kein
    Ergebnis (der Kalender weiß dort nichts von Feiertagen). -/
structure Kalenderjahre where
  von : Nat
  bis : Nat

/-- Der Tag, an dem eine auf den Tag `d` fallende Frist oder Fälligkeit tatsächlich endet: Fällt `d` auf einen Samstag, Sonntag,
    gesetzlichen Feiertag, Karfreitag oder 24. Dezember, ist es der nächste andere Tag (§ 108 Abs 3 und § 210 Abs 3 BAO;
    `BAO.Fristen.fristEnde` mit einer Frist von null Tagen). Der Kalender `k` und seine Jahre `b` sind Eingabe. `none` heißt nur: kein
    gültiges Datum oder ein Tag außerhalb der Jahre, für die der Kalender vollständig ist.
    @key 10003940/p210/abs3, 10003940/p108/abs3 -/
def verschoben (k : Kalender) (b : Kalenderjahre) (d : Datum) : Option Datum :=
  if d.gueltig && b.von ≤ d.jahr && d.jahr ≤ b.bis then
    let ende := Datum.ofTag (BAO.Fristen.fristEnde k (.tage 0) d)
    if ende.jahr ≤ b.bis then some ende else none
  else none

end AustrianLawLean.BAO.SelbstberechneteAbgaben

/-! ## Biersteuer: Antrag auf Erstattung (§ 3 Abs 7 und 8 BierStG) -/

namespace AustrianLawLean.BAO.Biererstattung

open AustrianLawLean.BierStG.Steuer
open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender kalender2026)
open AustrianLawLean.BAO.SelbstberechneteAbgaben (Kalenderjahre verschoben)

/-- Eine Charge: Liter, Stammwürze in Zehntelgrad Plato, unter Steueraussetzung gebraut, Lizenzbier. -/
structure Charge where
  liter : Nat
  zehntelPlato : Nat
  aussetzung : Bool
  lizenz : Bool

/-- Woher das Bier stammt (§ 3 Abs 8 Satz 3). -/
inductive Herkunft where | inland | auslandMitAmtlicherBestaetigung | auslandOhneBestaetigung
  deriving DecidableEq, Repr

/-- Ein Mangel des Antrags. -/
inductive Mangel where
  | auslandOhneBestaetigung | keinVollesJahr | keinNachweis | fristVersaeumt | unterlagen
  deriving DecidableEq, Repr

/-- Das Ergebnis: der Betrag in Hundertstelcent, die Mängel des Antrags, eine unstimmige Eingabe (die Mengen der Brauerei passen nicht
    zusammen oder das Antragsdatum ist kein Datum) oder ein Kalender, der das Fristende nicht kennt. -/
inductive Ausgang where
  | betragHc (hc : Nat)
  | mangel (m : List Mangel)
  | eingabeUnstimmig
  | kalenderOffen
  deriving DecidableEq, Repr

/-- Der letzte Antragstag für Steuer, die im Kalenderjahr `schuldjahr` entstanden ist: der 31. Dezember des Folgejahres, verschoben nach
    § 108 Abs 3 BAO (siehe „Befunde“, Annahme). `none`: der Kalender kennt das Jahr nicht.
    @key 10004874/p3/abs7/satz2 -/
def antragsende (k : Kalender) (b : Kalenderjahre) (schuldjahr : Nat) : Option Datum :=
  verschoben k b ⟨schuldjahr + 1, 12, 31⟩

/-- Ist der Antrag nach dem Fristende gestellt? Ohne bekanntes Fristende nicht feststellbar (`false`; das meldet `differenz` über
    `kalenderOffen`). -/
def spaet (ende : Option Datum) (antrag : Datum) : Bool :=
  match ende with
  | some e => decide (e.toTag < antrag.toTag)
  | none => false

/-- Die Mängel eines Antrags. Jede Voraussetzung ist notwendig: Bier aus dem Ausland braucht die amtliche Bestätigung (Abs 8 Satz 3), der
    Antrag gilt nur für volle Kalenderjahre und muss rechtzeitig sein (Abs 7 Satz 2), die Steuer muss nachweislich entrichtet sein
    (Abs 7 Satz 1), die Unterlagen sind beizufügen (Abs 8 Satz 2).
    @key 10004874/p3/abs8/satz2, 10004874/p3/abs8/satz3, 10004874/p3/abs7/satz1 -/
def maengel (ort : Herkunft) (volljahr nachweis unterlagen spaet : Bool) : List Mangel :=
  (if ort == .auslandOhneBestaetigung then [Mangel.auslandOhneBestaetigung] else []) ++
  (if volljahr then [] else [Mangel.keinVollesJahr]) ++
  (if nachweis then [] else [Mangel.keinNachweis]) ++
  (if spaet then [Mangel.fristVersaeumt] else []) ++
  (if unterlagen then [] else [Mangel.unterlagen])

/-- Passen die Mengen der Brauerei und das Antragsdatum zusammen? Das Lizenzbier darf die Lizenzmenge nicht übersteigen, das andere Bier
    zusammen mit der Lizenzmenge nicht die Gesamtjahreserzeugung; das Antragsdatum muss ein Datum sein. -/
def unstimmig (br : Brauerei) (cs : List Charge) (antrag : Datum) : Bool :=
  decide (br.gesamtjahreserzeugungLiter < br.lizenzLiter) ||
  decide (br.lizenzLiter < ((cs.filter (·.lizenz)).map Charge.liter).sum) ||
  decide (br.gesamtjahreserzeugungLiter < ((cs.filter (fun c => !c.lizenz)).map Charge.liter).sum + br.lizenzLiter) ||
  !antrag.gueltig

/-- Die Erstattung der Steuerdifferenz für die Chargen eines Kalenderjahres (nur Chargen der angegebenen Jahreserzeugung, keine
    Lagerüberträge). Der Kalender `k` mit seinen Jahren `b` bestimmt das Antragsende. Der Betrag steht nur, wenn kein Mangel vorliegt; sonst
    kommt die Liste der Mängel, eine unstimmige Eingabe oder ein Kalender ohne das Jahr.
    @key 10004874/p3/abs8/satz1 -/
def differenz (k : Kalender) (b : Kalenderjahre) (ort : Herkunft) (br : Brauerei) (cs : List Charge)
    (schuldjahr : Nat) (antrag : Datum) (volljahr nachweis unterlagen : Bool) : Ausgang :=
  if unstimmig br cs antrag then .eingabeUnstimmig
  else if (maengel ort volljahr nachweis unterlagen (spaet (antragsende k b schuldjahr) antrag)).isEmpty then
    match antragsende k b schuldjahr with
    | none => .kalenderOffen
    | some _ => .betragHc (cs.map fun c => erstattungHc br c.aussetzung c.lizenz c.liter (ganzeGrad c.zehntelPlato)).sum
  else .mangel (maengel ort volljahr nachweis unterlagen (spaet (antragsende k b schuldjahr) antrag))

/-- Die Mängel sind genau dann leer, wenn alle Voraussetzungen erfüllt sind. -/
theorem mangel_leer_gdw (o : Herkunft) (v n u s : Bool) :
    maengel o v n u s = [] ↔ (o ≠ .auslandOhneBestaetigung ∧ v = true ∧ n = true ∧ u = true ∧ s = false) := by
  cases o <;> cases v <;> cases n <;> cases u <;> cases s <;> decide

/-- Ein verspäteter Antrag trägt immer den Mangel ‚Frist versäumt‘, gleich was sonst fehlt (bei sonstigem Verlust). -/
theorem fristversaeumt_ist_mangel (o : Herkunft) (v n u : Bool) :
    Mangel.fristVersaeumt ∈ maengel o v n u true := by
  cases o <;> cases v <;> cases n <;> cases u <;> decide

/-- Ein Betrag wird nur ausgegeben, wenn alle Voraussetzungen erfüllt sind: Bier aus dem Ausland nur mit amtlicher Bestätigung, ein
    voller Kalenderjahr-Antrag mit Nachweis und Unterlagen, und der Antrag liegt nicht nach dem Antragsende. -/
theorem betrag_nur_wenn_voraussetzungen (k : Kalender) (b : Kalenderjahre) (o : Herkunft) (br : Brauerei)
    (cs : List Charge) (j : Nat) (antrag : Datum) (v n u : Bool) (x : Nat)
    (h : differenz k b o br cs j antrag v n u = .betragHc x) :
    o ≠ .auslandOhneBestaetigung ∧ v = true ∧ n = true ∧ u = true ∧
      ∃ e, antragsende k b j = some e ∧ e.toTag ≥ antrag.toTag := by
  unfold differenz at h
  split at h
  · cases h
  · split at h
    · rename_i hm
      split at h
      · cases h
      · rename_i e he
        have h1 := (mangel_leer_gdw o v n u (spaet (antragsende k b j) antrag)).1 (List.isEmpty_iff.1 hm)
        refine ⟨h1.1, h1.2.1, h1.2.2.1, h1.2.2.2.1, e, he, ?_⟩
        have h5 := h1.2.2.2.2
        simp only [spaet, he, decide_eq_false_iff_not] at h5
        omega
    · cases h

/-! ### Beispiele -/

/-- Die Kalenderjahre 2026 und 2027, für die `kalender2026` die freien Tage kennt. -/
private def jahre : Kalenderjahre := ⟨2026, 2027⟩

private def probe (o : Herkunft) (c : Charge) (antrag : Datum) : Ausgang :=
  differenz kalender2026 jahre o kleineBrauerei [c] 2026 antrag true true true

/-- Der Antrag am letzten Tag (31. Dezember 2027, ein Freitag) ist rechtzeitig, am 1. Jänner 2028 ist die Frist versäumt; Lizenzbier
    über der Lizenzmenge, mehr Bier als die Gesamtjahreserzeugung und Bier aus dem Ausland ohne Bestätigung sind je ein eigener Ausgang. -/
example : probe .inland ⟨100,129,true,false⟩ ⟨2027,12,31⟩ = .betragHc 96000 ∧
    probe .inland ⟨100,129,true,false⟩ ⟨2028,1,1⟩ = .mangel [.fristVersaeumt] ∧
    probe .inland ⟨100,129,true,true⟩ ⟨2027,6,30⟩ = .eingabeUnstimmig ∧
    probe .inland ⟨2000000,129,true,false⟩ ⟨2027,6,30⟩ = .eingabeUnstimmig ∧
    probe .inland ⟨100,129,true,false⟩ ⟨2027,2,30⟩ = .eingabeUnstimmig ∧
    probe .auslandOhneBestaetigung ⟨100,129,true,false⟩ ⟨2027,6,30⟩ = .mangel [.auslandOhneBestaetigung] ∧
    probe .auslandMitAmtlicherBestaetigung ⟨100,129,true,false⟩ ⟨2027,6,30⟩ = .betragHc 96000 := by
  decide +kernel

/-- Die übrigen Mängel einzeln und zusammen: kein voller Jahresantrag, kein Nachweis, keine Unterlagen. -/
example :
    differenz kalender2026 jahre .inland kleineBrauerei [⟨100,129,true,false⟩] 2026 ⟨2027,6,30⟩ false true true =
      .mangel [.keinVollesJahr] ∧
    differenz kalender2026 jahre .inland kleineBrauerei [⟨100,129,true,false⟩] 2026 ⟨2027,6,30⟩ true false true =
      .mangel [.keinNachweis] ∧
    differenz kalender2026 jahre .inland kleineBrauerei [⟨100,129,true,false⟩] 2026 ⟨2027,6,30⟩ true true false =
      .mangel [.unterlagen] ∧
    differenz kalender2026 jahre .auslandOhneBestaetigung kleineBrauerei [⟨100,129,true,false⟩] 2026 ⟨2028,3,1⟩ false false false =
      .mangel [.auslandOhneBestaetigung, .keinVollesJahr, .keinNachweis, .fristVersaeumt, .unterlagen] := by
  decide +kernel

/-- Ohne Kalender für das Jahr gibt es kein Antragsende: Für die Steuer von 2027 (Ende 2028) kennt `kalender2026` die freien Tage nicht. -/
example : differenz kalender2026 jahre .inland kleineBrauerei [⟨100,129,true,false⟩] 2027 ⟨2028,6,30⟩ true true true =
    .kalenderOffen := by
  decide +kernel

/-- Fällt der 31. Dezember auf einen Samstag (2022), endet die Frist am Montag, dem 2. Jänner 2023. Der Kalender ohne Feiertage genügt. -/
example : antragsende ({} : Kalender) ⟨2022, 2023⟩ 2021 = some ⟨2023, 1, 2⟩ ∧
    antragsende kalender2026 jahre 2026 = some ⟨2027, 12, 31⟩ ∧
    antragsende kalender2026 jahre 2025 = some ⟨2026, 12, 31⟩ := by
  decide +kernel

/-- Die Grenzen der Mengenprüfung und des Kalenders: Lizenzbier genau in Höhe der Gesamtjahreserzeugung und anderes Bier genau in Höhe der Gesamtjahreserzeugung sind
    noch stimmig, eine Menge mehr nicht; der Kalender hört mit dem Jahr 2027 auf (zu früh und zu spät gibt es kein Antragsende). -/
example :
    differenz kalender2026 jahre .inland ⟨1000, true, true, 1000, true⟩ [⟨100, 129, true, true⟩] 2026 ⟨2027, 6, 30⟩ true true true ≠ .eingabeUnstimmig ∧
    differenz kalender2026 jahre .inland ⟨1000, true, true, 1000, true⟩ [⟨1001, 129, true, true⟩] 2026 ⟨2027, 6, 30⟩ true true true = .eingabeUnstimmig ∧
    differenz kalender2026 jahre .inland ⟨1000, true, true, 0, false⟩ [⟨1000, 129, true, false⟩] 2026 ⟨2027, 6, 30⟩ true true true ≠ .eingabeUnstimmig ∧
    differenz kalender2026 jahre .inland ⟨1000, true, true, 0, false⟩ [⟨1001, 129, true, false⟩] 2026 ⟨2027, 6, 30⟩ true true true = .eingabeUnstimmig ∧
    differenz kalender2026 jahre .inland ⟨1000, true, true, 300, true⟩ [⟨300, 129, true, true⟩, ⟨700, 129, true, false⟩] 2026 ⟨2027, 6, 30⟩ true true true ≠ .eingabeUnstimmig ∧
    differenz kalender2026 jahre .inland ⟨1000, true, true, 300, true⟩ [⟨300, 129, true, true⟩, ⟨701, 129, true, false⟩] 2026 ⟨2027, 6, 30⟩ true true true = .eingabeUnstimmig ∧
    antragsende kalender2026 jahre 2024 = none ∧ antragsende kalender2026 jahre 2025 = some ⟨2026, 12, 31⟩ ∧
    antragsende kalender2026 jahre 2026 = some ⟨2027, 12, 31⟩ ∧ antragsende kalender2026 jahre 2027 = none := by
  decide +kernel

end AustrianLawLean.BAO.Biererstattung

/-! ## Versicherungssteuer: Sondervorauszahlung (§ 8 Abs 1a VersStG) -/

namespace AustrianLawLean.BAO.Versicherungstermin

open AustrianLawLean.VersStG.Steuerschuld
open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender kalender2026)
open AustrianLawLean.BAO.SelbstberechneteAbgaben (Kalenderjahre verschoben)

/-- Wer die Steuer schuldet. -/
inductive Rolle where | versicherer | fiskalvertreter | bevollmaechtigter | versicherungsnehmer
  deriving DecidableEq

/-- Wie ein Zwölftel auf volle Cent gebracht wird: kaufmännisch nach § 204 Abs 2 mit Abs 1 BAO oder abgeschnitten wie in
    `VersStG.Steuerschuld.sondervorauszahlung` (siehe „Spannungen“). -/
inductive Rundung where | kaufmaennisch | abgeschnitten
  deriving DecidableEq, Repr

/-- Das Ergebnis: nicht Verpflichtete, eine Fassung, die das Modell nicht rechnet, Entfall der Pflicht, unvollständige oder negative
    Summe oder der Betrag in Cent. -/
inductive Sonder where
  | nichtVerpflichtet | andereFassung | entfaellt | unvollstaendig | negativ | betragCent (cent : Nat)
  deriving DecidableEq, Repr

/-- Das erste Jahr, für das das Modell § 8 Abs 1a geprüft hat (siehe „Befunde“). -/
def ersteGepruefteFassung : Nat := 2012

/-- Ab diesem Jahr steht die Sondervorauszahlung in § 8 Abs 3 mit anderem Wortlaut (Fassung ab 1. Jänner 2028; § 12 Abs 3 Z 36 in der Fassung BGBl. I Nr. 129/2026). -/
def neueFassungAb : Nat := 2028

/-- Ein Zwölftel einer Summe in Cent, auf volle Cent gebracht. Kaufmännisch: ab einem halben Cent wird aufgerundet.
    @key 10003940/p204/abs1/satz2 -/
def zwoelftel (r : Rundung) (summe : Nat) : Nat :=
  match r with
  | .kaufmaennisch => (summe + 6) / 12
  | .abgeschnitten => summe / 12

/-- Die Sondervorauszahlung im Jahr `jahr`: ein Zwölftel der Summe der letzten zwölf Anmeldungszeiträume (Steuer und Haftungsbeträge in
    Cent, chronologisch von November des Vorjahres bis Oktober). Die Verpflichtung entfällt, wenn die Steuer für November bis zum
    Fälligkeitstag selbst berechnet und in selbstberechneter Höhe entrichtet ist. Die Rundung `r` ist Eingabe.
    @key 10003834/p8/abs1a/satz1, 10003834/p8/abs1a/satz3, 10003834/p8/abs1a/satz2 -/
def voraus (r : Rundung) (jahr : Nat) (rolle : Rolle) (ms : List (Int × Nat))
    (novBerechnetBisTermin novVollBezahltBisTermin : Bool) : Sonder :=
  if rolle == .versicherungsnehmer then .nichtVerpflichtet
  else if jahr < ersteGepruefteFassung || neueFassungAb ≤ jahr then .andereFassung
  else if novBerechnetBisTermin && novVollBezahltBisTermin then .entfaellt
  else if ms.length ≠ 12 then .unvollstaendig
  else
    let summe := (ms.map fun m => m.1 + (m.2 : Int)).sum
    if summe < 0 then .negativ else .betragCent (zwoelftel r summe.toNat)

/-- Der Fälligkeitstag der Sondervorauszahlung: der 15. Dezember des Jahres, verschoben nach § 210 Abs 3 BAO.
    @key 10003834/p8/abs1a/satz1 -/
def faellig (k : Kalender) (b : Kalenderjahre) (jahr : Nat) : Option Datum :=
  verschoben k b ⟨jahr, 12, 15⟩

/-- Die abschneidende Rundung ist genau die des Grundmoduls: Für zwölf Monatssummen in Cent liefert `voraus` mit `abgeschnitten` das
    Ergebnis von `VersStG.Steuerschuld.sondervorauszahlung`. -/
theorem abgeschnitten_wie_steuerschuld (xs : List Nat) (hx : xs.length = 12) (j : Nat) (rolle : Rolle)
    (hr : (rolle == .versicherungsnehmer) = false) (h1 : ersteGepruefteFassung ≤ j) (h2 : j < neueFassungAb) :
    voraus .abgeschnitten j rolle (xs.map fun (x : Nat) => ((x : Int), (0 : Nat))) false false =
      .betragCent (sondervorauszahlung xs) := by
  have hs : ((xs.map fun (x : Nat) => ((x : Int), (0 : Nat))).map fun m => m.1 + (m.2 : Int)).sum = (xs.sum : Int) := by
    clear hx
    induction xs with
    | nil => rfl
    | cons a t ih => simp_all
  have hl : (xs.map fun (x : Nat) => ((x : Int), (0 : Nat))).length = 12 := by simp [hx]
  have hj : (j < ersteGepruefteFassung || neueFassungAb ≤ j) = false := by
    simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not]; omega
  simp only [List.map_map] at hs
  unfold voraus
  simp [hr, hj, hs, hl, zwoelftel, sondervorauszahlung]

/-- Das kaufmännische Runden liegt höchstens einen Cent über dem Abschneiden und nie darunter. -/
theorem zwoelftel_hoechstens_ein_cent (s : Nat) :
    zwoelftel .abgeschnitten s ≤ zwoelftel .kaufmaennisch s ∧ zwoelftel .kaufmaennisch s ≤ zwoelftel .abgeschnitten s + 1 := by
  simp only [zwoelftel]
  omega

/-- Die Spannung zum Grundmodul in einem Fall: 1 206 Cent Jahressumme (106 und elfmal 100) ergeben kaufmännisch 101 Cent, abgeschnitten
    100 Cent wie `sondervorauszahlung`. -/
theorem rundungsspannung :
    zwoelftel .kaufmaennisch 1206 = 101 ∧ zwoelftel .abgeschnitten 1206 = 100 ∧
    sondervorauszahlung (106 :: List.replicate 11 100) = 100 := by
  decide

/-- Hat der Versicherer die Steuer für November rechtzeitig berechnet und in der Höhe entrichtet, entfällt die Sondervorauszahlung
    (§ 8 Abs 1a Satz 3). Das gilt in der Fassung bis 2027 für alle außer dem Versicherungsnehmer, gleich was sonst eingegeben ist. -/
theorem entfall_bei_novemberzahlung (r : Rundung) (j : Nat) (rolle : Rolle) (ms : List (Int × Nat))
    (hr : (rolle == .versicherungsnehmer) = false) (h1 : ersteGepruefteFassung ≤ j) (h2 : j < neueFassungAb) :
    voraus r j rolle ms true true = .entfaellt := by
  have hj : (j < ersteGepruefteFassung || neueFassungAb ≤ j) = false := by
    simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not]; omega
  simp [voraus, hr, hj]

/-- Ein Betrag steht nur bei zwölf Anmeldungszeiträumen und nur, wenn die Pflicht nicht entfallen ist. -/
theorem betrag_nur_mit_zwoelf_monaten (r : Rundung) (j : Nat) (rolle : Rolle) (ms : List (Int × Nat)) (a b : Bool) (c : Nat)
    (h : voraus r j rolle ms a b = .betragCent c) : ms.length = 12 ∧ (a && b) = false := by
  unfold voraus at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · cases h
        · rename_i _ _ hnov hl
          refine ⟨by omega, ?_⟩
          simpa using hnov

/-- Beispiele: elf Monate zu je 100 Cent und ein erster Monat mit 105 oder 106 Cent (Summe 1 205 oder 1 206): abgeschnitten 100, 100;
    kaufmännisch 100, 101. Eine negative Gesamtsumme, ein falscher Zeitraum, der Versicherungsnehmer und die Fassungsgrenzen. -/
private def probe (r : Rundung) (m : Int) :=
  voraus r 2026 .versicherer ((m, 0) :: List.replicate 11 (100, 0)) false false

example : probe .kaufmaennisch 105 = .betragCent 100 ∧ probe .kaufmaennisch 106 = .betragCent 101 ∧
    probe .abgeschnitten 105 = .betragCent 100 ∧ probe .abgeschnitten 106 = .betragCent 100 ∧
    probe .abgeschnitten 107 = .betragCent 100 ∧ probe .kaufmaennisch 107 = .betragCent 101 ∧
    probe .kaufmaennisch (-20) = .betragCent 90 ∧ probe .kaufmaennisch (-1200) = .negativ ∧
    probe .abgeschnitten (-1100) = .betragCent 0 ∧ probe .abgeschnitten (-1101) = .negativ ∧
    voraus .kaufmaennisch 2026 .versicherer [] false false = .unvollstaendig ∧
    voraus .kaufmaennisch 2026 .versicherungsnehmer [] true true = .nichtVerpflichtet ∧
    voraus .kaufmaennisch 2026 .bevollmaechtigter [] true true = .entfaellt ∧
    voraus .kaufmaennisch 2026 .versicherer [] true false = .unvollstaendig ∧
    voraus .kaufmaennisch 2026 .versicherer [] false true = .unvollstaendig ∧
    voraus .kaufmaennisch 2027 .versicherer [] true true = .entfaellt ∧
    voraus .kaufmaennisch 2028 .versicherer [] true true = .andereFassung ∧
    voraus .kaufmaennisch 2011 .versicherer [] true true = .andereFassung ∧
    voraus .kaufmaennisch 2012 .fiskalvertreter [] true true = .entfaellt := by
  decide +kernel

/-- Der 15. Dezember 2026 ist ein Dienstag, die Fälligkeit bleibt; 2027 ein Mittwoch. Ein Kalender ohne das Jahr gibt nichts aus. -/
example : faellig kalender2026 ⟨2026, 2027⟩ 2026 = some ⟨2026, 12, 15⟩ ∧
    faellig kalender2026 ⟨2026, 2027⟩ 2027 = some ⟨2027, 12, 15⟩ ∧
    faellig kalender2026 ⟨2026, 2027⟩ 2028 = none ∧
    faellig ({} : Kalender) ⟨2025, 2025⟩ 2025 = some ⟨2025, 12, 15⟩ := by
  decide +kernel

end AustrianLawLean.BAO.Versicherungstermin

/-! ## Werbeabgabe und Digitalsteuer: Zahlungstermin (§ 4 WerbeAbgG, § 5 DiStG) -/

namespace AustrianLawLean.BAO.Werbungstermine

open AustrianLawLean.WerbeAbgG.Abgabe
open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender kalender2026)
open AustrianLawLean.BAO.SelbstberechneteAbgaben (Kalenderjahre verschoben)

/-- Welche Abgabe: die Digitalsteuer oder die Werbeabgabe (klassische Werbung). -/
inductive Art where | digital | klassisch
  deriving DecidableEq, Repr

/-- Wie die Grenze von 10 000 Euro wirkt (siehe „Spannungen“): Freigrenze (bei Erreichen die ganze Summe) oder Freibetrag (nur der
    übersteigende Teil). -/
inductive Lesart where | freigrenze | freibetrag
  deriving DecidableEq, Repr

/-- Der Zahlungstermin oder der Grund, warum es keinen gibt. -/
inductive Termin where
  | ungueltig | andereFassung | keinUmsatz | unterGrenze | kalenderOffen | faellig (d : Datum)
  deriving DecidableEq, Repr

/-- Das erste Jahr der Fassungen, die das Modell rechnet: § 4 Abs 1 WerbeAbgG mit der Grenze von 10 000 Euro und das DiStG gelten ab 2020
    (RIS-Fassungen vom 1. Jänner 2020). -/
def ersteFassung : Nat := 2020

/-- Bleibt die Summe unter der Grenze? Freigrenze: erreicht sie 10 000 Euro nicht. Freibetrag: übersteigt sie 10 000 Euro nicht.
    @key 20000689/p4/abs4/satz1 -/
def unterGrenze (l : Lesart) (bisherCent laufendCent : Nat) : Bool :=
  match l with
  | .freigrenze => decide (bisherCent + laufendCent < freigrenze)
  | .freibetrag => decide (bisherCent + laufendCent ≤ freigrenze)

/-- Der Zahlungstermin für das im Monat angefallene Entgelt: der 15. des zweitfolgenden Monats, verschoben nach § 210 Abs 3 BAO; bei
    der Werbeabgabe nur, wenn die Grenze erreicht ist (Lesart `l`). Das Jahr und der Kalender sind Eingabe.
    @key 20000689/p4/abs1, 20010780/p5/abs1 -/
def zahlung (k : Kalender) (b : Kalenderjahre) (l : Lesart) (art : Art) (jahr monat bisherCent laufendCent : Nat) : Termin :=
  if monat < 1 ∨ monat > 12 then .ungueltig
  else if jahr < ersteFassung then .andereFassung
  else if laufendCent = 0 then .keinUmsatz
  else if art == .klassisch && unterGrenze l bisherCent laufendCent then .unterGrenze
  else match verschoben k b (Datum.plusMonate ⟨jahr, monat, 15⟩ 2) with
    | none => .kalenderOffen
    | some d => .faellig d

/-- Die Lesarten der Grenze unterscheiden sich nur, wenn die Summe genau 10 000 Euro beträgt. -/
theorem lesarten_nur_an_der_grenze (k : Kalender) (b : Kalenderjahre) (art : Art) (j m bisher laufend : Nat)
    (h : bisher + laufend ≠ freigrenze) :
    zahlung k b .freigrenze art j m bisher laufend = zahlung k b .freibetrag art j m bisher laufend := by
  have hg : unterGrenze .freigrenze bisher laufend = unterGrenze .freibetrag bisher laufend := by
    simp only [unterGrenze]
    by_cases h1 : bisher + laufend < freigrenze
    · simp [h1]; omega
    · have h2 : ¬ bisher + laufend ≤ freigrenze := by omega
      simp [h1, h2]
  simp only [zahlung, hg]

/-- Die Digitalsteuer kennt keine Grenze: Den Ausgang ‚unter der Grenze‘ gibt es nur bei der Werbeabgabe. -/
theorem unter_grenze_nur_klassisch (k : Kalender) (b : Kalenderjahre) (l : Lesart) (art : Art) (j m bisher laufend : Nat)
    (h : zahlung k b l art j m bisher laufend = .unterGrenze) : art = .klassisch := by
  unfold zahlung at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · rename_i h4
          cases art
          · simp at h4
          · rfl
        · split at h <;> cases h

/-- Ein Vorleister: sein Entgelt in Cent, ob er zur selben Gruppe gehört, und das Unternehmen. -/
structure Vorleistung where
  cent : Nat
  gleicheGruppe : Bool
  andererAnbieter : DigiStG.Steuer.Unternehmen

/-- Die Ausgaben für Vorleistungen anderer Onlinewerbeleister, die nicht zur selben Gruppe gehören, in einer Lesart der Inlandsschwelle:
    nach Abzug der Vorleistungen oder brutto (siehe „Befunde“, Lesart).
    @key 20010780/p3/abs1/satz2 -/
def externeLesart (brutto : Bool) (leistungen : List Vorleistung) : Nat :=
  ((leistungen.filter fun l => !l.gleicheGruppe &&
    (if brutto then DigiStG.Steuer.onlinewerbeleisterBrutto else DigiStG.Steuer.onlinewerbeleister) l.andererAnbieter).map
      Vorleistung.cent).sum

/-- Das Ergebnis beider Lesarten: einig oder die beiden verschiedenen Summen. -/
inductive Vorleistungen where
  | einig (cent : Nat)
  | uneins (netto brutto : Nat)
  deriving DecidableEq, Repr

/-- Die Vorleistungen anderer Onlinewerbeleister; fallen die Lesarten auseinander, stehen beide Summen da. -/
def externe (leistungen : List Vorleistung) : Vorleistungen :=
  let n := externeLesart false leistungen
  let b := externeLesart true leistungen
  if n = b then .einig n else .uneins n b

/-- ‚Uneins‘ gibt es nur, wenn die beiden Lesarten verschiedene Summen ergeben. -/
theorem externe_uneins_nur_bei_verschiedenen_lesarten (ls : List Vorleistung) (a b : Nat)
    (h : externe ls = .uneins a b) : a ≠ b := by
  simp only [externe] at h
  split at h
  · cases h
  · cases h
    assumption

/-! ### Beispiele -/

/-- Die Grenze: Mit 999 998 Cent bisher und 1 Cent im Monat bleibt die Summe unter 10 000 Euro; mit 999 999 und 1 ist sie erreicht
    (Freigrenze) und der Termin des Novembers 2026 ist der 15. Jänner 2027. Der Jänner 2026 bei der Digitalsteuer: der 15. März ist ein
    Sonntag, also der 16. März. -/
example : zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .klassisch 2026 10 999998 1 = .unterGrenze ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .klassisch 2026 11 999999 1 = .faellig ⟨2027, 1, 15⟩ ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .digital 2026 1 0 1 = .faellig ⟨2026, 3, 16⟩ ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .digital 2026 12 0 0 = .keinUmsatz ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .klassisch 2026 12 0 0 = .keinUmsatz := by
  decide +kernel

/-- Die Lesarten fallen bei genau 10 000 Euro auseinander (Freigrenze: fällig; Freibetrag: nichts oberhalb der Grenze). Die Digitalsteuer
    kennt die Grenze nicht. Monat 13, ein Jahr vor den Fassungen und ein Jahr, das der Kalender nicht kennt. -/
example : zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .klassisch 2026 11 999999 1 = .faellig ⟨2027, 1, 15⟩ ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freibetrag .klassisch 2026 11 999999 1 = .unterGrenze ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freibetrag .klassisch 2026 11 999999 2 = .faellig ⟨2027, 1, 15⟩ ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freibetrag .digital 2026 11 999999 1 = .faellig ⟨2027, 1, 15⟩ ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .klassisch 2026 13 0 1 = .ungueltig ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .klassisch 2026 0 0 1 = .ungueltig ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .digital 2019 5 0 1 = .andereFassung ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .digital 2020 5 0 1 = .kalenderOffen ∧
    zahlung kalender2026 ⟨2026, 2027⟩ .freigrenze .digital 2027 11 0 1 = .kalenderOffen := by
  decide +kernel

/-- Die Vorleistungen: Der Anbieter derselben Gruppe zählt nie, ein Anbieter unter den Schwellen in keiner Lesart; mit einem
    Anbieter, dessen Schwelle nur brutto erreicht ist, fallen die Lesarten auseinander. -/
example :
    externe [⟨100, true, DigiStG.Steuer.konzern⟩, ⟨200, false, DigiStG.Steuer.konzern⟩,
      ⟨500, false, ⟨false, 0, 0, 0⟩⟩] = .einig 200 ∧
    externe [⟨100, true, DigiStG.Steuer.konzern⟩] = .einig 0 ∧
    externe [] = .einig 0 := by
  decide +kernel

/-- Die Lesarten der Inlandsschwelle fallen auseinander, wenn die Vorleistungen den Inlandsumsatz unter 25 Millionen Euro drücken: Das Unternehmen mit 30 Millionen Euro Inlandsumsatz
    und 6 Millionen Euro Vorleistungen ist nach Abzug kein Onlinewerbeleister (netto 24 Millionen), brutto schon. -/
example :
    externeLesart true [⟨100, false, ⟨true, 1200000000000, 3000000000, 600000000⟩⟩] = 100 ∧
    externeLesart false [⟨100, false, ⟨true, 1200000000000, 3000000000, 600000000⟩⟩] = 0 ∧
    externe [⟨100, false, ⟨true, 1200000000000, 3000000000, 600000000⟩⟩] = .uneins 0 100 := by
  decide +kernel

end AustrianLawLean.BAO.Werbungstermine
