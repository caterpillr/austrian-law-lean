import AustrianLawLean.WEG.Aenderung
import AustrianLawLean.WEG.Minderheit
import AustrianLawLean.WEG.Verwaltung

/-!
# Fall 3.3: Wallbox in der Tiefgarage

## Sachverhalt

Lena ist Wohnungseigentümerin einer Wohnung und eines Tiefgaragenstellplatzes im Haus Mustergasse 12 mit
20 Wohnungseigentümern. Sie hat ein Elektroauto und will an ihrem Stellplatz eine Wallbox zum Langsamladen
(Ladeleistung wenige Kilowatt; ob eine Vorrichtung „Langsamladen“ ist, sagt das Gesetz nicht, hier ist
es unstrittig) anbringen. Das Ladekabel führt über die Garagendecke durch allgemeine Teile der
Liegenschaft zum Stromkasten, abgerechnet wird über einen eigenen Zähler. Im Haus gibt es
keine Ladeanlage. Am 10. Jänner 2027 schickt sie allen
19 anderen Wohnungseigentümern an ihre Anschrift ein Schreiben, das den Einbau klar und verständlich
beschreibt und darauf hinweist, dass ein unterbliebener Widerspruch als Zustimmung gilt. 17 Eigentümer
reagieren nicht, einer stimmt ausdrücklich zu. Der Nachbar von Stellplatz 8 widerspricht am 20. Februar
2027 per E-Mail. Heute ist der 11. März 2027.

Gilt die Zustimmung aller als erteilt, wenn niemand widerspricht? Was ändert der Widerspruch des Nachbarn?
Wer zahlt, wenn die Garage durch die Leitung später teurer zu erhalten ist? Und was geschieht, wenn die
Eigentümergemeinschaft später lieber eine gemeinsame Ladeanlage mit Mehrheitsbeschluss errichtet?

## Was der Fall zeigt

Der Fall führt durch mehrere Module: Änderung durch einen Wohnungseigentümer (`WEG.Aenderung`), Anfechtung
und Fristen (`WEG.Minderheit`), Rücklage (`WEG.Verwaltung`) und die Mehrheit nach § 24 Abs 4 (`WEG.Beschluss`).

* **Ohne Widerspruch: Zustimmung gilt (`ohne_widerspruch`):** Wenn alle 19 ordnungsgemäß verständigt sind
  und bis zum 10. März 2027 niemand widerspricht, gilt die Zustimmung jedes Schweigenden vom 11. März an
  als erteilt (§ 16 Abs 5 WEG). Am 10. März läuft die Frist noch (`fristende_zwei_monate`). Der Stellplatz
  ist Lenas Wohnungseigentumsobjekt, die Leitung nimmt allgemeine Teile in Anspruch.
* **Der Widerspruch des Nachbarn (`widerspruch_nachbar`):** Der E-Mail-Widerspruch vom 20. Februar ist
  rechtzeitig und in dauerhaft speicherbarer Form. Seine Zustimmung gilt damit nicht als erteilt; weil die
  Änderung zum Langsamladen „jedenfalls“ nicht verweigert werden darf, wenn sie nichts schädigt und kein Anschluss an
  eine bestehende Einrichtung möglich und zumutbar ist (im Haus gibt es keine Ladeanlage; § 16
  Abs 2 Satz 3 Z 2), kann Lena das Gericht anrufen, das die Zustimmung ersetzt. Ein mündlicher Widerspruch
  oder einer nach dem 10. März hätte die Fiktion nicht gehindert (`widerspruch_zu_spaet_oder_muendlich`).
* **Variante: schon eine Ladeanlage im Haus (`anlage_schon_vorhanden`):** Gibt es bereits eine Anlage, an die ein Anschluss
  möglich und zumutbar ist, greift die „jedenfalls“-Regel nicht (ErläutRV 1174 BlgNR XXVII. GP, Zitat in
  `WEG.Aenderung`). Dann muss das Gericht Übung des Verkehrs oder ein wichtiges Interesse prüfen.
  Wer nicht widerspricht, gilt weiterhin als zustimmend (§ 16 Abs 5 nennt die Bedingung nicht).
* **Wesentliche Beeinträchtigung (`wesentliche_beeintraechtigung`):** Auch ein Schweigender muss eine
  wesentliche und dauernde Beeinträchtigung seines Objekts nicht dulden (§ 16 Abs 5 letzter Satz). Die
  Fiktion macht die Wallbox in diesem Fall nicht rechtmäßig.
* **Schnellladen hat keine Fiktion (`schnellladen_im_fall`):** Würde Lena eine Vorrichtung zum Schnellladen
  anbringen, gäbe es keine Fiktion, und die Zustimmung wäre nur ersetzbar, wenn die Änderung der Übung des
  Verkehrs entspricht oder einem wichtigen Interesse dient.
* **Kosten (`kosten_der_aenderung`):** Die Änderung erfolgt auf Lenas Kosten (§ 16 Abs 2 Satz 1). Kostet die
  Erhaltung der Garagendecke wegen der Leitung 200 Euro jährlich mehr, trägt Lena diese Mehrkosten (Abs 6).
  Die Kosten der Eigentümergemeinschaft, etwa für den Strom der Beleuchtung, folgen weiter den
  Miteigentumsanteilen (§ 32 Abs 1; siehe `WEG.Verwaltung`).
* **Variante: gemeinsame Ladeanlage (`gemeinsame_ladeanlage`):** Beschließen 60 von 100 Anteilen eine
  gemeinsame Elektro-Ladeanlage (40 stimmen dagegen), ist das nach § 24 Abs 4 beschlossen. Lena muss ihre
  Einzelladestation nur dann zugunsten der gemeinsamen Anlage unterlassen, wenn die Anlage in Betrieb ist,
  die Eigentümergemeinschaft das auf Grundlage eines Beschlusses verlangt, die Versorgung durch die
  gemeinsame Anlage besser genützt wird und seit der Errichtung der Einzelladestation mindestens fünf Jahre
  vergangen sind (§ 16 Abs 8). Nach vier Jahren und elf Monaten nicht, nach fünf Jahren und einem Monat ja.
* **Anfechtung der Variante (`anfechtung_gemeinsame_anlage`):** Ob die gemeinsame Ladeanlage in die
  ordentliche oder außerordentliche Verwaltung fällt, ist im Einzelfall zu beurteilen; das Modell rechnet
  mit der außerordentlichen Verwaltung (§ 29). Der Beschluss wird am 1. April 2027 angeschlagen. Wer
  überstimmt wurde und von der Beschlussfassung verständigt war, hat bis 1. Juli 2027 Zeit, Aufhebung zu
  verlangen (drei Monate), nicht bis 2. Juli. Das Gericht hebt ihn nicht wegen der Kosten auf, wenn die
  Mehrheit den nicht gedeckten Rest trägt (§ 29 Abs 3).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
WEG 2002 § 16 (`NOR40263403`, in Kraft seit 1. September 2024), § 24 (`NOR40240614`), § 29
(`NOR40240617`), § 31 (`NOR40240619`), § 32 (`NOR40240620`).

## Nicht modelliert

* Alle Wertungen: ob die Wallbox schädigt oder schutzwürdige Interessen beeinträchtigt (Parameter
  `keineSchaedigung`), ob jemand „wesentlich und dauernd“ beeinträchtigt wäre, ob die gemeinsame Anlage
  die Versorgung „besser nützt“.
* Das Gerichtsverfahren zur Ersetzung der Zustimmung, die elektrotechnische und behördliche Seite
  (Anschluss, Zähler, Mitwirkung nach § 16 Abs 3), Förderungen, Brandschutzfragen.
* Ob eine bestehende Einrichtung da ist und ob ihr Anschluss zumutbar ist, sind Angaben (`ladePvAnschlussUnmoeglich`,
  `anschlussUnzumutbar`).
* Die Ladeleistung: Das Modell nimmt „Langsamladen“ als Eingabe (`ladestation true`). Der Wortlaut
  enthält keine Grenze in Kilowatt.
* Die Kostenverteilung der gemeinsamen Ladeanlage (Verbrauchsabhängige Kosten; § 32 Abs 3 und 4), die
  Einordnung in ordentliche oder außerordentliche Verwaltung und die Zubehörobjekte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.3: Wallbox in der Tiefgarage (§§ 16, 24, 29, 32 WEG 2002) | `ohne_widerspruch`, `widerspruch_nachbar`, `wesentliche_beeintraechtigung`, `gemeinsame_ladeanlage`

namespace AustrianLawLean.Faelle.Wallbox

open WEG.Aenderung

/-- Lenas Änderung: Wallbox zum Langsamladen am eigenen Stellplatz, das Kabel läuft über allgemeine Teile.
    Angenommen (Wertungen): `beeintraechtigungMoeglich := ja` und `keineSchaedigung := ja` gelten zugleich
    ohne Widerspruch, weil § 16 Abs 2 Satz 2 WEG die Zustimmungspflicht schon an die bloße Möglichkeit einer
    Beeinträchtigung schutzwürdiger Interessen knüpft (hier durch die Leitung über allgemeine Teile),
    während § 16 Abs 2 Satz 3 Z 1 WEG die gerichtliche Ersetzung nur bei einer Schädigung des Hauses oder
    einer Beeinträchtigung schutzwürdiger Interessen versagt, „zur Folge hat“ (OGH RS0083236: nicht jede
    Beeinträchtigung steht entgegen, sondern nur eine wesentliche Beeinträchtigung, die das Verfügungsrecht
    zurücktreten lässt; die Trennung von „möglich“ und „Folge“ ist Auslegung, nicht Rechtssatz). Fremde Objekte sind nicht betroffen; daher bleiben `wesentlichUndDauernd := offen`
    und `zumutbar := offen` unerheblich. Angenommen ist außerdem, dass es im Haus keine Ladeeinrichtung gibt, an die sie
    anschließen könnte (`ladePvAnschlussUnmoeglich := ja`). -/
def lenasWallbox : Aenderung :=
  { art := .ladestation true, allgemeineTeile := true, ladePvAnschlussUnmoeglich := .ja,
    beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }

/-- Variante: Im Haus gibt es schon eine Ladeanlage, an die Lena anschließen kann (`ladePvAnschlussUnmoeglich := nein`) und
    der Anschluss ist ihr zumutbar (`anschlussUnzumutbar := nein`, Annahme). Ohne Übung des Verkehrs und wichtiges Interesse
    (Annahmen) ersetzt das Gericht die Zustimmung dann nicht; offen gelassen, hängt es an den Wertungen. -/
theorem anlage_schon_vorhanden :
    zustimmung { lenasWallbox with ladePvAnschlussUnmoeglich := .nein, anschlussUnzumutbar := .nein,
                                   uebungDesVerkehrs := .nein, wichtigesInteresse := .nein } = .erforderlichVerweigerbar ∧
    zustimmung { lenasWallbox with ladePvAnschlussUnmoeglich := .nein, anschlussUnzumutbar := .nein }
      = .erforderlichErsetzungOffen := by
  decide

/-- Die Verständigung vom 10. Jänner 2027: übersandt (`uebersandt := true`), mit Hinweis auf die Rechtsfolge
    (`rechtsfolgenGenannt := true`, Voreinstellungen in Richtung `zustimmungFingiert`); angenommen (Wertung):
    die geplante Änderung ist klar und verständlich beschrieben (`beschreibungKlar := ja`). -/
def verstaendigung : Verstaendigung := { zugang := ⟨2027, 1, 10⟩, beschreibungKlar := .ja }

/-- Heute: 11. März 2027. -/
def heute : WEG.Frist.Tag := ⟨2027, 3, 11⟩

/-- Wenn niemand widerspricht: Alle 19 anderen schweigen, die Fiktion greift für jeden (mit den Annahmen
    von `lenasWallbox` und `verstaendigung`: `keineSchaedigung := ja`, `beschreibungKlar := ja`). Am
    10. März läuft die Frist noch, die Zustimmung gilt noch nicht als erteilt (es bleibt bei der
    gerichtlichen Ersetzungsmöglichkeit); ab 11. März gilt sie als erteilt. -/
theorem ohne_widerspruch :
    ausgang lenasWallbox (List.replicate 19 (verstaendigung, .still)) heute = .zugestimmt ∧
    ausgang lenasWallbox (List.replicate 19 (verstaendigung, .still)) ⟨2027, 3, 10⟩
      = .gerichtlicheErsetzungMoeglich := by
  decide

/-- Vor Ablauf der Zweimonatsfrist (10. März 2027) steht bei angenommener Schädigung
    (`keineSchaedigung := nein`) schon `zustimmungFehlt` fest, auch wenn `beschreibungKlar` beim
    Schweigenden noch offen ist (`ausgang_vor_fristablauf_schaedigung`, AP 177). -/
example :
    ausgang { lenasWallbox with keineSchaedigung := .nein }
      [({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 10⟩ = .zustimmungFehlt := by
  decide

/-- Die Frist beträgt zwei Monate ab Zugang: bis einschließlich 10. März 2027. -/
theorem fristende_zwei_monate :
    WEG.Frist.Tag.fristende ⟨2027, 1, 10⟩ 2 = ⟨2027, 3, 10⟩ := by decide

/-- Der Sachverhalt: Von 19 schweigen 17, einer stimmt zu, der Nachbar widerspricht. Die Zustimmung ist
    nicht von allen gegeben, aber ersetzbar. Der Widerspruch vom 20. Februar per E-Mail ist rechtzeitig
    (innerhalb von zwei Monaten nach Zugang) und formgerecht (dauerhaft speicherbare elektronische Form). -/
theorem widerspruch_nachbar :
    ausgang lenasWallbox
      (List.replicate 17 (verstaendigung, .still) ++
        [(verstaendigung, .zugestimmt), (verstaendigung, .widerspruch)]) heute
      = .gerichtlicheErsetzungMoeglich ∧
    zustimmung lenasWallbox = .erforderlichErsetzbar ∧
    fiktion (.ladestation true) verstaendigung (some { tag := ⟨2027, 2, 20⟩ }) heute = .widersprochen := by
  decide

/-- Ein mündlicher Widerspruch oder einer nach dem 10. März hindert die Fiktion nicht. -/
theorem widerspruch_zu_spaet_oder_muendlich :
    fiktion (.ladestation true) verstaendigung (some { tag := ⟨2027, 3, 11⟩ }) heute = .zustimmungFingiert ∧
    fiktion (.ladestation true) verstaendigung (some { tag := ⟨2027, 2, 20⟩, formgerecht := false }) heute
      = .zustimmungFingiert := by
  decide

/-- Wer wesentlich und dauernd beeinträchtigt wäre, muss trotz Schweigens nicht dulden. -/
theorem wesentliche_beeintraechtigung :
    fiktion (.ladestation true) verstaendigung none heute = .zustimmungFingiert ∧
    darfOhneDuldung true true = false ∧ darfOhneDuldung true false = true := by
  decide

/-- Eine Vorrichtung zum Schnellladen: keine Fiktion. Bei angenommener Beeinträchtigungsmöglichkeit
    (`beeintraechtigungMoeglich := ja`) ist die Zustimmung ohne Übung des Verkehrs und ohne wichtiges Interesse
    (Annahme der Wertung: `wichtigesInteresse := nein`; bei offenem wichtigem Interesse bliebe die Ersetzbarkeit offen)
    schon bei offener Schädigungswertung (`keineSchaedigung := offen`) nicht ersetzbar; mit Übung des
    Verkehrs und angenommener Schadlosigkeit (`keineSchaedigung := ja`) ist sie ersetzbar. -/
theorem schnellladen_im_fall :
    fiktion (.ladestation false) verstaendigung none heute = .nichtAnwendbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                 beeintraechtigungMoeglich := .ja } = .erforderlichVerweigerbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .ja,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
      = .erforderlichErsetzbar := by
  decide

/-- Kosten: 200 Euro Mehrkosten für die Erhaltung der Garagendecke trägt Lena; ohne Inanspruchnahme
    allgemeiner Teile wären es keine. Die Beleuchtungskosten der Garage (60 000 Cent im Jahr) folgen den
    Anteilen: Lenas Anteil von 30 von 1000 sind 1800 Cent. -/
theorem kosten_der_aenderung :
    mehrkostenDesAenderers true 20000 = 20000 ∧ mehrkostenDesAenderers false 20000 = 0 ∧
    ABGB.Miteigentum.verteile 60000 [30, 970] = [1800, 58200] ∧
    WEG.Verwaltung.schluessel .uebrige .gesetzlich false = .miteigentumsanteile := by
  decide

/-- Variante: 60 von 100 Anteilen sind für die gemeinsame Ladeanlage, 40 dagegen: beschlossen. Die
    Einzelladestation muss nach vier Jahren und elf Monaten (59 Monate) noch nicht weichen, nach 61
    Monaten ja; ohne laufende gemeinsame Anlage nie. -/
theorem gemeinsame_ladeanlage :
    WEG.Beschluss.beschlossen 100 60 40 = true ∧
    muss_unterlassen 100 60 40 true true 59 = false ∧
    muss_unterlassen 100 60 40 true true 61 = true ∧
    muss_unterlassen 100 60 40 false true 61 = false := by
  decide

/-- Variante, Anfechtung: Anschlag am 1. April 2027. Wer verständigt war, hat bis 1. Juli Zeit, nicht bis
    2. Juli. Die Mehrheit trägt den nicht gedeckten Rest: Das Gericht hebt den Beschluss nicht wegen der
    Kosten auf. Ohne Kostenübernahme und mit zu kleiner Rücklage würde es das tun. -/
theorem anfechtung_gemeinsame_anlage :
    WEG.Minderheit.aufhebungsantragRechtzeitig true ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧
    WEG.Minderheit.aufhebungsantragRechtzeitig true ⟨2027, 4, 1⟩ ⟨2027, 7, 2⟩ = .nein ∧
    WEG.Minderheit.entscheidung { nichtAusRuecklageGedeckt := true, mehrheitTraegtRest := true } = .bleibt ∧
    WEG.Minderheit.entscheidung { nichtAusRuecklageGedeckt := true } = .aufheben := by
  decide +kernel

end AustrianLawLean.Faelle.Wallbox
