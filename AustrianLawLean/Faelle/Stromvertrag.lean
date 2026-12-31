import AustrianLawLean.ElWG.Lieferung
import AustrianLawLean.ElWG.Versorgung
import AustrianLawLean.ElWG.Eigenerzeugung
import AustrianLawLean.Grundlagen.Bauen

/-!
# Fall 3.5: Preiserhöhung, Mahnung und die Dach-PV

## Sachverhalt

Familie Wagner bewohnt ein Reihenhaus und ist Haushaltskunde ihres Stromlieferanten. Der
Liefervertrag ist unbefristet und läuft seit 1. September 2026. Am 4. Dezember 2026 schreibt der
Lieferant, der Preis steige mit 1. Jänner 2027; ein Grund steht nicht im Brief. Die Wagners überlegen
zu wechseln. Ihre Jahresrechnung hat eine hohe Nachzahlung ergeben, die sie nicht auf einmal zahlen
können; zahlen sie nicht, droht der Netzbetreiber mit der Abschaltung: eine Mahnung per einfachem
Brief mit zehn Tagen Frist, Abschaltung am Donnerstag, dem 24. Dezember 2026 (der 25. Dezember ist ein
Freitag und ein gesetzlicher Feiertag). Im Frühjahr 2027 wollen sie auf das Dach eine
Photovoltaikanlage mit 12 kW setzen (dieselbe wie im Fall 3.4), gemeinsam mit dem Bäcker von nebenan
und der Gemeinde in einer Energiegemeinschaft ihren Strom teilen; auch die Supermarktkette an der
Ecke möchte mitmachen. Die Nachbarin hat ein Balkonkraftwerk mit 600 W.

Darf der Lieferant so erhöhen? Wann ginge es? Wie schnell können die Wagners wechseln, und was gilt bei
einer Bindungsfrist? Wie lange können sie die Nachzahlung abstottern? Darf der Netzbetreiber am
24. Dezember abschalten, und was wäre rechtens? Was gilt für die PV-Anlage, die Energiegemeinschaft und
das Balkonkraftwerk?

## Was der Fall zeigt

Der Fall führt durch die drei Module des Pakets (Liefervertrag, Versorgung, Eigenerzeugung) des
Elektrizitätswirtschaftsgesetzes (ElWG), das seit 24. Dezember 2025 das ElWOG 2010 ablöst.

* **Die Preiserhöhung hat drei Fehler (`preiserhoehung_unwirksam`):** Die Mitteilung nennt keinen Anlass
  (§ 21 Abs 5 Satz 1: unwirksam), sie kommt weniger als einen Monat vor Wirksamkeit (Abs 2) und die
  Erhöhung läge vier Monate nach Lieferbeginn (1. September bis 1. Jänner), vor Ablauf der
  Sechs-Monats-Sperre (Abs 3). Mit
  vollständiger Mitteilung und Wirkung ab 1. April 2027 wäre sie mangelfrei (`preiserhoehung_april`);
  nur bei Steuern und Abgaben ginge es auch sofort.
* **Wechsel und Kündigung (`wechsel_und_kuendigung`):** Ohne Bindungsfrist kann der Kunde jederzeit mit
  zwei Wochen Frist kündigen, der Lieferant braucht acht Wochen. Mit einer Bindungsfrist von
  24 Monaten ist die Kündigung nach zwölf Monaten möglich (§ 24). Der Wechsel selbst darf höchstens
  drei Wochen dauern, technisch 24 Stunden (§ 25 Abs 2).
* **Ratenzahlung (`nachzahlung_raten`):** Die Nachzahlung aus der Jahresrechnung kann der Haushalt
  über 12 Monate abzahlen, in begründeten Fällen über 18; bei einer Monatsrechnung nur sechs Monate
  und einmal im Jahr (§ 28).
* **Abschaltung am 24. Dezember (`abschaltung_heiligabend`):** Das Mahnverfahren hat sechs Mängel (eine
  Mahnung, zu kurze Frist, nicht eingeschrieben, ohne Folgeninformation und Hinweise, Nachfrist läuft
  noch), und der 24. Dezember ist der letzte Arbeitstag vor einem Feiertag (§ 34 Abs 1 und 3). Ein
  vollständiges Mahnverfahren würde am 28. Dezember nicht entgegenstehen
  (`abschaltung_nach_feiertag`). Auf die Grundversorgung können sie sich berufen; die Sicherheit darf
  höchstens einen Monatsbetrag betragen (`grundversorgung_sicherheit`).
* **PV, Energiegemeinschaft, Balkonkraftwerk (`pv_und_gemeinschaft`):** Für das Dach braucht es 2027 in der Regel weder
  Genehmigung noch Anzeige (§ 13 Abs 4 EABG, `EABG.Verfahren.verfahren`; der Fall rechnet diese Frage nicht nach).
  Die 12-kW-Anlage muss im Mai
  2027 mit der Einrichtung zur Steuerbarkeit gebaut werden, der Netzbetreiber muss sie bis Juni 2029
  ansteuerbar machen (§ 76). Die Erneuerbare-Energie-Gemeinschaft aus Familie, Gemeinde und Bäckerei
  (Teilnahme nicht Haupttätigkeit) ist zulässig (§ 79 Abs 2 EAG), die Supermarktkette darf nicht
  Mitglied sein, aber nach § 68 Abs 4 ElWG bis 6 MW am Teilen teilnehmen. Das Balkonkraftwerk mit 600 W
  ist eine Kleinsterzeugungsanlage: keine Pflicht zur Steuerbarkeit, kein eigener Zählpunkt außer auf
  Antrag (§ 77).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ElWG § 6 (`NOR40273921`), § 21 (`NOR40273936`), § 24 (`NOR40273939`), § 25 (`NOR40273940`), § 26
(`NOR40274115`), § 28 (`NOR40273943`), § 30 (`NOR40273945`), § 31 (`NOR40273946`), § 34
(`NOR40273949`), § 65 (`NOR40274122`), § 66 (`NOR40273981`), § 68 (`NOR40273983`), § 70
(`NOR40273985`), § 76 (`NOR40273992`), § 77 (`NOR40273993`); EAG § 79 (`NOR40242346`).

## Nicht modelliert

* Ob die Preiserhöhung angemessen ist (eine Wertung, seit AP 177 vom Typ `Grundlagen.Wertung.Wertung`; hier angenommen: `ja`), Berechnung der Fristen nach Tagen, die
  Höhe der Nachzahlung und der Stromkosten, vertragliche Preisgleitklauseln (§ 21 Abs 1 Satz 2).
* Die Rechtsfolgen eines fehlerhaften Mahnverfahrens (Schadenersatz, Wiedereinschaltung), der
  Vorauszahlungszähler (§§ 29, 30 Abs 4), der gestützte Preis (§§ 36 bis 40).
* Bauliche Genehmigung der Anlage (Fall 3.4), Netzanschluss und Netzentgelte, Förderungen nach dem
  EAG, Meldung der gemeinsamen Energienutzung an den Netzbetreiber (§ 70 Abs 2).
* Die Zeitpunkte sind Kalendermonate (Genauigkeit: Monat), nicht Tage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.5: Preiserhöhung, Mahnung und die Dach-PV (ElWG, EAG) | `preiserhoehung_unwirksam`, `abschaltung_heiligabend`, `pv_und_gemeinschaft`

namespace AustrianLawLean.Faelle.Stromvertrag

open ElWG Grundlagen.Bauen

/-- Teil 1: Die Preiserhöhung der Wagners: Haushaltskunde, unbefristet, Mitteilung ohne Anlass,
    weniger als ein Monat vorher (Wirksamkeit am 1. Jänner, Mitteilung am 4. Dezember), vier
    Monate seit Lieferbeginn am 1. September bis zur Wirksamkeit. -/
def erhoehung : Lieferung.Preisaenderung :=
  { geschuetzt := true, unbefristet := true, mitteilungVollstaendig := false,
    monateVorWirksamkeit := 0, monateSeitLetzterAenderung := 4, angemessen := .ja }

/-- Teil 1: Drei Mängel: unvollständige und zu späte Mitteilung, Erhöhung vor Ablauf von sechs
    Monaten. -/
theorem preiserhoehung_unwirksam :
    Lieferung.maengel erhoehung =
      [.mitteilungUnvollstaendig, .mitteilungZuSpaet, .erhoehungZuFrueh] := by
  decide

/-- Teil 1 (Variante): Mit vollständiger Mitteilung am 4. Dezember und Wirkung ab 1. April 2027 (drei
    Monate Vorlauf, sieben Monate seit Lieferbeginn) gibt es keinen Mangel. Wäre es die Weitergabe
    einer geänderten Steuer, wäre es ebenfalls mangelfrei. -/
theorem preiserhoehung_april :
    Lieferung.maengel
        { erhoehung with
          mitteilungVollstaendig := true
          monateVorWirksamkeit := 3
          monateSeitLetzterAenderung := 7 } = [] ∧
    Lieferung.maengel { erhoehung with steuerAbgabe := true } = [] := by
  decide

/-- Teil 2: Ohne Bindungsfrist ist die Kündigung jederzeit möglich (zwei Wochen), der Lieferant
    braucht acht; mit 24 Monaten Bindung geht es nach zwölf Monaten. Der Wechsel darf drei Wochen
    dauern (22 Tage nicht), technisch 24 Stunden. -/
theorem wechsel_und_kuendigung :
    Lieferung.fruehesteKuendigungMonate none = 0 ∧
    Lieferung.fruehesteKuendigungMonate (some 24) = 12 ∧
    Lieferung.fristKundeWochen = 2 ∧ Lieferung.fristLieferantWochen = 8 ∧
    Lieferung.wechselDauerOk 21 = true ∧ Lieferung.wechselDauerOk 22 = false ∧
    Lieferung.technischerWechselOk 24 = true := by
  decide

/-- Teil 3: Nachzahlung aus der Jahresrechnung: zwölf Monate Raten, begründet 18; aus einer
    Monatsrechnung sechs Monate, aber nur einmal im Jahr. -/
theorem nachzahlung_raten :
    Lieferung.ratenMonate true .jahr false false = some 12 ∧
    Lieferung.ratenMonate true .jahr true false = some 18 ∧
    Lieferung.ratenMonate true .monat false false = some 6 ∧
    Lieferung.ratenMonate true .monat false true = none := by
  decide

/-- Der Netzbetreiber droht mit einem einzigen einfachen Brief, zehn Tage Frist. -/
def mahnung : Versorgung.Mahnverfahren :=
  { mahnungen := 1, kuerzesteNachfristTage := 10, zweiteMahnungMitFolgen := false,
    letzteEingeschrieben := false, hinweiseBeiJederMahnung := false, tageSeitLetzterMahnung := 10 }

/-- Ein vollständiges Mahnverfahren: zwei Mahnungen, drei Wochen Nachfrist, alles beachtet. -/
def mahnungVollstaendig : Versorgung.Mahnverfahren :=
  { mahnung with
    mahnungen := 2
    kuerzesteNachfristTage := 21
    zweiteMahnungMitFolgen := true
    letzteEingeschrieben := true
    hinweiseBeiJederMahnung := true
    tageSeitLetzterMahnung := 21 }

/-- Teil 4: Die Abschaltung am 24. Dezember hat sechs Mängel des Mahnverfahrens und fällt auf den
    letzten Arbeitstag vor einem gesetzlichen Feiertag. -/
theorem abschaltung_heiligabend :
    Versorgung.hindernisse true false true mahnung =
      [.zuWenigeMahnungen, .nachfristZuKurz, .folgenInfoFehlt, .nichtEingeschrieben,
       .hinweiseFehlen, .nachfristLaeuft, .verbotenerTag] := by
  decide

/-- Teil 4 (Variante): Mit vollständigem Mahnverfahren stünde § 34 der Abschaltung am 28. Dezember
    (kein letzter Arbeitstag vor einem Feiertag oder Wochenende) nicht entgegen, am 24. Dezember
    schon. -/
theorem abschaltung_nach_feiertag :
    Versorgung.hindernisse true false false mahnungVollstaendig = [] ∧
    Versorgung.hindernisse true false true mahnungVollstaendig = [.verbotenerTag] := by
  decide

/-- Teil 4: Grundversorgung: Bei einem Monatsbetrag von 140 Euro (14 000 Cent) dürfen 140 Euro als
    Sicherheit verlangt werden, 150 nicht; nach sechs Monaten ohne Verzug sind sie zurückzuzahlen. -/
theorem grundversorgung_sicherheit :
    Versorgung.sicherheitZulaessig 14000 14000 = true ∧
    Versorgung.sicherheitZulaessig 15000 14000 = false ∧
    Versorgung.sicherheitRueckzahlen 6 = true := by
  decide

/-- Die Photovoltaikanlage der Wagners (wie im Fall 3.4): 12 kW. -/
def pv : Photovoltaik := ⟨kilowatt 12, true, 100, true⟩

/-- Teil 5: Die 12-kW-Anlage, im Mai 2027 errichtet, braucht die Einrichtung zur Steuerbarkeit; der
    Netzbetreiber muss sie bis Juni 2029 ansteuerbar machen. Die Gemeinschaft aus Familie, Gemeinde
    und Bäckerei (Teilnahme nicht Haupttätigkeit) ist zulässig; mit der Supermarktkette (großes
    Unternehmen) nicht, die kann aber mit bis zu 6 MW in der Gebotszone am Teilen teilnehmen. Die
    Anlagen im Lokalbereich genügen für die Gemeinschaft. Das Balkonkraftwerk mit 600 W ist
    Kleinsterzeugung: keine Pflicht, kein eigener Zählpunkt ohne Antrag. -/
theorem pv_und_gemeinschaft :
    Eigenerzeugung.steuerbarkeitPflicht pv.leistung true (Eigenerzeugung.monat 2027 5) = true ∧
    Eigenerzeugung.ansteuerbarkeitBis pv.leistung = some (Eigenerzeugung.monat 2029 6) ∧
    Eigenerzeugung.istEEG [.natuerlichePerson, .gemeinde, .kmu false] true false = true ∧
    Eigenerzeugung.istEEG [.natuerlichePerson, .gemeinde, .kmu false, .grossunternehmen] true false
      = false ∧
    Eigenerzeugung.gemeinsameNutzungOk true 6000 true = true ∧
    Eigenerzeugung.eegAnlagenOk .lokal = true ∧
    Eigenerzeugung.istKleinsterzeugung 600 = true ∧
    Eigenerzeugung.steuerbarkeitPflicht 600 true (Eigenerzeugung.monat 2027 5) = false ∧
    Eigenerzeugung.eigenerZaehlpunkt 600 false = some false := by
  decide

/-- Eigenverbrauch: Bei 5500 kWh Verbrauch und 2200 kWh direkt vom Dach bleiben 3300 kWh
    entgeltpflichtiger Netzbezug (§ 65 Abs 4, Annahme: der Rest kommt aus dem Netz). -/
theorem eigenverbrauch_wagner : Eigenerzeugung.entgeltpflichtigerBezug 5500 2200 = 3300 := by
  decide

end AustrianLawLean.Faelle.Stromvertrag
