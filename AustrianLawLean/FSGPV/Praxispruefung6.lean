import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Pruefung
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Praktische Fahrprüfung: Ablauf, Abbruch, Zulassung (§§ 6, 14 FSG-PV)

Wie läuft die Fahrprüfung ab, wer fährt mit, wann darf oder muss abgebrochen werden, und wer darf antreten?

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Fahrprüfungsverordnung, Gesetzesnummer `10012725`: § 6 (`NOR40172204`) ab 1. Jänner 2016, § 14 (`NOR40140902`) ab 5. Juli 2012. Anlagen: Anl. 1 (`NOR40218387`) Prüfungsprotokoll als PDF:
Teile A bis D je Klasse, Ergebnis ‚bestanden‘ oder ‚nicht bestanden‘, Feld ‚Fahrtabbruch‘ mit Grund, Anl. 2 (`NOR40172207`) vorläufiger Führerschein als PDF: nur in Österreich und mit Lichtbildausweis, vgl. `FSG/Pruefung`. Davor antwortet das Modell `offen`.
Fahrzeug: `FSGPV/Pruefungsfahrzeug`. Zulassung, zwölf Tage und Dauer der Prüfungsfahrt: `FSG/Pruefung`.

§ 6 Abs 1 Schlussteil: „Die praktische Fahrprüfung hat in der in Z 1 bis 4 genannten Reihenfolge abzulaufen, jedoch ist es zulässig, die Übungen im verkehrsfreien Raum (Z 2) vor der Überprüfung am Fahrzeug (Z 1) durchzuführen.“

§ 6 Abs 5 Sätze 5 und 6: „Er darf nur Weisungen erteilen, durch deren Befolgung bei richtigem Verhalten des Kandidaten und anderer Straßenbenützer voraussichtlich eine Gefährdung der Verkehrssicherheit nicht eintreten kann. Die Befolgung eines Auftrages zu einem
verbotenen Verhalten darf nicht zu Ungunsten des Kandidaten gewertet werden.“

§ 6 Abs 10: „Die praktische Fahrprüfung ist abzubrechen, wenn dem Kandidaten nicht zugemutet werden kann, die Fahrt wegen eines unvorhergesehenen Ereignisses, wie etwa unverschuldeter Unfall, Witterungseinflüsse oder Fahrzeugdefekt, fortzusetzen. In diesem Fall kann
der Kandidat bei der folgenden praktischen Prüfung verlangen, nur das Fahren im Verkehr zu wiederholen, falls die Überprüfungen am Fahrzeug und die Fahrübungen gemäß § 11 Abs. 4 Z 1 und 2 FSG abgelegt wurden.“

§ 14 Abs 3: „Strebt ein Kandidat für die Fahrprüfung neben der Klasse B auch eine oder mehrere der Klassen C(C1), CE(C1E), D(D1) oder DE(D1E) an, so darf die praktische Fahrprüfung für die Klasse B nicht am selben Tag stattfinden wie jene für die Klasse(n) C(C1),
CE(C1E), D(D1) oder DE(D1E).“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **LVwG Niederösterreich LVwG-AV-1155/001-2019** (10. Juni 2020, `ECLI:AT:LVWGNI:2020:LVwG.AV.1155.001.2019`), zu § 6: »Eine Prüfungsentscheidung (hier: praktische Fahrprüfung) ist kein Bescheid, sondern ein Gutachten, dessen inhaltliche Überprüfung verwehrt ist.
  Überprüfbar ist nur, ob das Prüfungsergebnis in einer vom Gesetz – oder gemäß einer auf dem Gesetz beruhenden Vorschrift – vorgesehenen Art zustande gekommen ist.« Ein eigener Rechtsbehelf gegen das Ergebnis besteht nach diesem und dem Salzburger Erkenntnis nicht. Die Folge ist nicht gerechnet.
* **LVwG Kärnten KLVwG-665/2/2020** (8. Juni 2020, `ECLI:AT:LVWGKA:2020:KLVwG.665.2.2020`): Anders als die beiden hat das Gericht in der Beschwerde gegen die Abweisung des Antrags auf Ausdehnung der Lenkberechtigung auch das Ergebnis der Prüfung beurteilt:
  Es kommt »zu dem Ergebnis, dass das Ergebnis der praktischen Prüfung am 01.10.2019 schlüssig und nachvollziehbar ist«. Die Beschwerde wurde abgewiesen. Nicht gerechnet.
* **LVwG Salzburg 405-4/3586/1/4-2020** (10. November 2020, `ECLI:AT:LVWGSA:2020:405.4.3586.1.4.2020`): Ebenso; Anträge auf Streichung von Fehlern im Prüfungsprotokoll und auf Änderung von ‚Nicht Bestanden‘ auf ‚Bestanden‘ sind unzulässig. Im Wortlaut des dritten Rechtssatzes:
  »Es haben weder die Führerscheinbehörde noch das Verwaltungsgericht rechtlich die Möglichkeit, das Ergebnis einer Fahrprüfung der Beschwerdeführerin inhaltlich nachzuprüfen.«
* **VwGH** (zur Norm § 6): RIS-Abfrage ‚FSG-PV §6‘ und ‚FSG-PV 1997 §6‘ je 0 Treffer. Bei den Landesverwaltungsgerichten ‚FSG-PV §6‘ 12 Treffer (Rechtssätze und Texte); gelesen sind die oben genannten und LVwG-AV-238/001-2019 (Prüfungsstandort, hier nicht einschlägig).

## Befunde

* **Wer nach einem unverschuldeten Abbruch nur die Fahrt wiederholen will, darf das:** Überprüfung und Übungen entfallen dann, wenn sie schon abgelegt waren (`fsgpv_nur_verkehr`).
* **Nicht alle Klassen bestanden und kein Führerschein gewünscht:** Ob es den vorläufigen Führerschein dann trotzdem gibt, sagt der Text nicht (`fsgpv_mehrere_klassen`).

## Spannungen

**Wortlautfragen** (keine Entscheidung gefunden):

* § 6 Abs 9 nennt Gründe, aus denen die Prüfung abgebrochen werden ‚darf‘, sagt aber nicht ausdrücklich, ob sie danach als nicht bestanden gilt (Abs 8 kennt nur ‚bestanden‘ und ‚nicht bestanden‘, Abs 10 regelt nur seine eigenen Gründe). Offen ist auch, ob nach einem
  Abbruch die zwölf Tage des § 11 Abs 6 FSG laufen, denn die Frist gilt für den ‚nicht bestandenen‘ Teil. Nach zwölf Tagen ist die Sperre jedenfalls abgelaufen.
* § 6 Abs 10 verlangt nur, dass Überprüfung und Fahrübungen ‚abgelegt‘ wurden, nicht ‚bestanden‘.
* § 6 Abs 4 Satz 8 nennt C als Ausweis für Prüfungen der Klasse D und B für F, sagt aber nicht, ob das auch für D1 und DE gilt.
* § 6 Abs 11 Satz 2 ordnet den vorläufigen Führerschein für jede bestandene Klasse an; die Sätze 3 und 4 nennen bei einem Nein zur Ausstellung nur, dass kein Kostenblatt auszuhändigen ist.
* § 6 Abs 5 Satz 3 verlangt die Einhaltung der ‚im § 4 angeführten Vorschriften‘; § 4 zählt heute Themenbereiche auf (schon in der Fassung 2012 ebenso, keine Folge der Novelle 2013).

## Annahmen

* **Lesart:** Die Besprechung entfällt nur, wenn keine Fehler dafür vorliegen (Abs 6 Satz 6); die Reihenfolge der übrigen Teile bleibt.
* **Lesart zu § 6 Abs 4 Satz 7:** ‚ohne geeigneten Sitz‘ bezieht sich nur auf das Kraftfahrzeug, nicht auf Zugmaschine und Kraftrad.
* **Lesart zu § 6 Abs 9 Z 5:** ‚Klasse A‘ meint auch A1 und A2.
* Zu § 6 Abs 4 Satz 8: `besitz` nennt alle erteilten Klassen der Person; was eine Klasse nach § 2 Abs 3 FSG mitumfasst, zählt mit (`FSG.Klassen.berechtigt`).
* **Lesart zu § 6 Abs 12 Satz 2:** Die drei Tage beginnen am Tag nach der Entgegennahme; ob ein freier letzter Tag rückt, ist offen.
* **Lesart zu § 14 Abs 2:** ‚Unterklasse des Zugfahrzeuges‘ ist bei C1E auch C, bei D1E auch D.

## Nicht modelliert

* @nicht-modelliert 10012725/p6/abs3/satz4: Übungsplatz zulässig; keine Voraussetzung.
* @nicht-modelliert 10012725/p6/abs4/satz1-3: Beurteilung nach Protokoll und Strecke; Sollbestimmungen ohne Rechnung.
* @nicht-modelliert 10012725/p6/abs4/satz9: Hospitant und Auditor dürfen teilnehmen.
* @nicht-modelliert 10012725/p6/abs5/satz1-5: Strecke ansagen, Beurteilungsinhalt, Deutlichkeit und Zulässigkeit der Weisungen (Wertungen ohne Rechnung).
* @nicht-modelliert 10012725/p6/abs6/satz1: Gespräch über erlebte Situationen (Beurteilung).
* @nicht-modelliert 10012725/p6/abs6/satz4: An geeigneter Stelle halten.
* @nicht-modelliert 10012725/p6/abs7: Fähigkeiten, die festzustellen sind (Beurteilungsinhalt, Prüfungsstoff).
* @nicht-modelliert 10012725/p6/abs8: Festhalten der Eindrücke und Eintragung im Protokoll, Erläuterung bei Nichtbestehen.
* @nicht-modelliert 10012725/p6/abs11/satz4: Kein Kostenblatt ohne Wunsch nach Führerschein; gerechnet in `Pruefungsgebuehr15.kostenblattAushaendigen`.
* @nicht-modelliert 10012725/p6/abs11/satz5: Registereintrag der Entscheidung.
* @nicht-modelliert 10012725/p6/abs12/satz1: Der Kandidat hat bekanntzugeben, ob er den alten Führerschein behält; die Folge steht in Satz 2 (Behördenweg).
* @nicht-modelliert 10012725/p6/abs12/satz4: Registereintrag.
* @nicht-modelliert 10012725/p6/abs13: Vorbereitung der Papiere durch Fahrschule oder Behörde.
* @nicht-modelliert 10012725/anl1: Prüfungsprotokoll (Vordruck als PDF).
* @nicht-modelliert 10012725/anl2: Vorläufiger Führerschein (Vordruck als PDF); Geltung in `FSG/Pruefung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 14 FSG-PV (Teile und Reihenfolge, Übungen, Mitfahrende, Abbruch, Wiederholung, mehrere Klassen, Zulassung), LVwG-AV-1155/001-2019, LVwG Salzburg 405-4/3586/1/4-2020, KLVwG-665/2/2020 | `fsgpv_reihenfolge`, `fsgpv_uebungen`, `fsgpv_mitfahren`, `fsgpv_abbruch_faelle`, `fsgpv_nur_verkehr`, `fsgpv_behoerdenwege`, `fsgpv_mehrere_klassen`, `fsgpv_zulassung_faelle`, `fsgpv_praxis_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.FSGPV.Praxispruefung6

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse berechtigt)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.FSG.Stichtag (seit)

/-- Stichtag des § 6 in der gelesenen Fassung. -/
def seit6 (tag : Datum) (w : Wertung) : Wertung := seit ⟨2016, 1, 1⟩ tag w

/-! ## Teile und Reihenfolge (Abs 1) -/

/-- Die vier Teile der Prüfung. -/
inductive Teil where
  | fahrzeug | uebungen | verkehr | besprechung
  deriving DecidableEq, Repr

/-- § 6 Abs 10 Satz 2: Darf beim nächsten Mal verlangt werden, nur das Fahren im Verkehr zu wiederholen? Nach Abbruch nach Abs 10 und wenn Überprüfung und Übungen abgelegt wurden; fehlt eines davon nach Abs 10, nicht. Sonst sagt der Satz nichts.

* @key 10012725/p6/abs10/satz2 -/
def nurVerkehrWiederholbar (tag : Datum) (abbruchNachAbs10 ueberpruefungAbgelegt uebungenAbgelegt : Bool) : Wertung :=
  seit6 tag (if abbruchNachAbs10 then ofBool (ueberpruefungAbgelegt && uebungenAbgelegt) else .offen)

/-- § 6 Abs 1: Ist der Ablauf zulässig? Die Teile in der Reihenfolge 1 bis 4, wobei die Übungen vor die Überprüfung am Fahrzeug dürfen. Die Besprechung darf fehlen, wenn keine Fahrfehler sie erfordern (Abs 6 Satz 6).
    `nurVerkehr`: Der Kandidat verlangt, nur das Fahren im Verkehr zu wiederholen, und darf das (Abs 10 Satz 2, `nurVerkehrWiederholbar`); nur dann darf der Ablauf allein aus Fahrt (und Besprechung) bestehen.

* @key 10012725/p6/abs1/satz1
* @key 10012725/p6/abs1/z1
* @key 10012725/p6/abs1/z2
* @key 10012725/p6/abs1/z3
* @key 10012725/p6/abs1/z4
* @key 10012725/p6/abs1/s1
* @key 10012725/p6/abs6/satz6
* @key 10012725/p6/abs10/satz2 -/
def ablaufZulaessig (tag : Datum) (teile : List Teil) (besprechungNoetig : Bool) (nurVerkehr : Wertung) : Wertung :=
  let passt (b : List Teil) : Bool := teile == b ++ [.besprechung] || (!besprechungNoetig && teile == b)
  seit6 tag (if passt [.fahrzeug, .uebungen, .verkehr] || passt [.uebungen, .fahrzeug, .verkehr] then .ja
    else if passt [.verkehr] then nurVerkehr else .nein)

/-- Reihenfolge an Fällen: Übungen zuerst ist zulässig, Verkehr vor den Übungen nicht; die Besprechung darf nur fehlen, wenn sie nicht nötig ist. -/
theorem fsgpv_reihenfolge :
    ablaufZulaessig ⟨2026, 12, 28⟩ [.fahrzeug, .uebungen, .verkehr, .besprechung] true .nein = .ja ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.uebungen, .fahrzeug, .verkehr, .besprechung] true .nein = .ja ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.fahrzeug, .verkehr, .uebungen, .besprechung] true .nein = .nein ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.fahrzeug, .uebungen, .verkehr] false .nein = .ja ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.fahrzeug, .uebungen, .verkehr] true .nein = .nein ∧
    ablaufZulaessig ⟨2015, 12, 31⟩ [.fahrzeug, .uebungen, .verkehr] false .nein = .offen := by
  decide +kernel

/-- Nach einem Abbruch nach Abs 10: nur die Fahrt genügt, wenn das Verlangen zulässig ist; ohne diese Voraussetzung nicht, ungeklärt bleibt es offen. -/
theorem fsgpv_nur_verkehr :
    ablaufZulaessig ⟨2026, 12, 28⟩ [.verkehr, .besprechung] true .ja = .ja ∧ ablaufZulaessig ⟨2026, 12, 28⟩ [.verkehr] false .ja = .ja ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.verkehr] true .ja = .nein ∧ ablaufZulaessig ⟨2026, 12, 28⟩ [.verkehr] false .nein = .nein ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.verkehr] false .offen = .offen ∧ ablaufZulaessig ⟨2026, 12, 28⟩ [.fahrzeug, .verkehr] false .ja = .nein ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.verkehr] false (nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true true) = .ja ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.verkehr] false (nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true false) = .nein := by
  decide +kernel

/-! ## Überprüfung und Übungen (Abs 2 und 3) -/

/-- Die Klassen mit Anhänger. -/
def mitAnhaenger (k : Klasse) : Bool := k == .BE || k == .CE || k == .C1E || k == .DE || k == .D1E

/-- § 6 Abs 2: Genügt die Überprüfung am Fahrzeug? Mindestens drei Themenbereiche; bei BE, CE(C1E) und DE(D1E) muss ‚Anhänger an-, abschließen‘ dabei sein, und beim Ankuppeln stehen Zugfahrzeug und Anhänger nicht in einer Linie. AM: nicht geregelt.

* @key 10012725/p6/abs2/satz1
* @key 10012725/p6/abs2/satz2 -/
def ueberpruefungGenuegt (tag : Datum) (k : Klasse) (themen : Nat) (anhaengerThema nichtInLinie : Bool) : Wertung :=
  if k == .AM then .offen
  else seit6 tag (ofBool (decide (3 ≤ themen) && (!mitAnhaenger k || (anhaengerThema && nichtInLinie))))

/-- § 6 Abs 3 Satz 2: Genügen die Übungen der Klasse B? Mindestens drei, darunter jedenfalls Umkehren und Parklücke. Widersprüchliche Zahlen (mehr Pflichtübungen als Übungen) werden nicht entschieden.

* @key 10012725/p6/abs3/satz2 -/
def uebungenBGenuegen (tag : Datum) (anzahl : Nat) (umkehren parkluecke : Bool) : Wertung :=
  if anzahl < umkehren.toNat + parkluecke.toNat then .offen
  else seit6 tag (ofBool (decide (3 ≤ anzahl) && umkehren && parkluecke))

/-- § 6 Abs 3 Satz 1: In den anderen Klassen sind alle Übungen des Protokolls durchzuführen (nicht nur eine Auswahl). `vorgesehen` und `durchgefuehrt` sind Zahlen; mehr als vorgesehen wird nicht entschieden. Für B gilt Satz 2, für AM nichts.

* @key 10012725/p6/abs3/satz1 -/
def alleUebungenDurchgefuehrt (tag : Datum) (k : Klasse) (vorgesehen durchgefuehrt : Nat) : Wertung :=
  if k == .B || k == .AM || vorgesehen < durchgefuehrt then .offen
  else seit6 tag (ofBool (durchgefuehrt == vorgesehen))

/-- § 6 Abs 3 Satz 3: Ist die Geschwindigkeit mit einer Messanlage zu prüfen? Bei Übungen der Klasse A(A1, A2), bei denen das Protokoll eine Mindestgeschwindigkeit nennt.

* @key 10012725/p6/abs3/satz3 -/
def messanlageNoetig (tag : Datum) (k : Klasse) (mindestgeschwindigkeitImProtokoll : Bool) : Wertung :=
  seit6 tag (ofBool ((k == .A || k == .A1 || k == .A2) && mindestgeschwindigkeitImProtokoll))

/-- Überprüfung und Übungen an der Grenze. -/
theorem fsgpv_uebungen :
    ueberpruefungGenuegt ⟨2026, 12, 28⟩ .B 3 false false = .ja ∧ ueberpruefungGenuegt ⟨2026, 12, 28⟩ .B 2 false false = .nein ∧
    ueberpruefungGenuegt ⟨2026, 12, 28⟩ .BE 3 true true = .ja ∧ ueberpruefungGenuegt ⟨2026, 12, 28⟩ .BE 3 false true = .nein ∧ ueberpruefungGenuegt ⟨2026, 12, 28⟩ .CE 3 true false = .nein ∧
    ueberpruefungGenuegt ⟨2026, 12, 28⟩ .AM 3 false false = .offen ∧
    uebungenBGenuegen ⟨2026, 12, 28⟩ 3 true true = .ja ∧ uebungenBGenuegen ⟨2026, 12, 28⟩ 2 true true = .nein ∧ uebungenBGenuegen ⟨2026, 12, 28⟩ 3 false true = .nein ∧
    uebungenBGenuegen ⟨2026, 12, 28⟩ 3 true false = .nein ∧ uebungenBGenuegen ⟨2026, 12, 28⟩ 1 true true = .offen ∧
    alleUebungenDurchgefuehrt ⟨2026, 12, 28⟩ .A 5 5 = .ja ∧ alleUebungenDurchgefuehrt ⟨2026, 12, 28⟩ .C 5 4 = .nein ∧ alleUebungenDurchgefuehrt ⟨2026, 12, 28⟩ .B 7 3 = .offen ∧
    messanlageNoetig ⟨2026, 12, 28⟩ .A2 true = .ja ∧ messanlageNoetig ⟨2026, 12, 28⟩ .A2 false = .nein ∧ messanlageNoetig ⟨2026, 12, 28⟩ .B true = .nein := by
  decide +kernel

/-! ## Wer fährt mit (Abs 4) -/

/-- § 6 Abs 4 Sätze 4 bis 6: Nehmen die nötigen Personen teil? Immer ein Fahrprüfer. Bei Ausbildung nach § 122, § 122a KFG oder § 19 FSG genügt eine Lehrperson, ein Ausbildner oder ein Begleiter; sonst braucht es die Lehrperson der Fahrschule. Bei Klasse F darf sie fehlen.

* @key 10012725/p6/abs4/satz4
* @key 10012725/p6/abs4/satz5
* @key 10012725/p6/abs4/satz6 -/
def teilnahmeGenuegt (tag : Datum) (k : Klasse) (privatOderLehrlingsausbildung fahrpruefer lehrperson ausbildnerOderBegleiter : Bool) : Wertung :=
  seit6 tag (ofBool (fahrpruefer && (k == .F || lehrperson || (privatOderLehrlingsausbildung && ausbildnerOderBegleiter))))

/-- Das Fahrzeug der Prüfungsfahrt, soweit § 6 Abs 4 Satz 7 danach unterscheidet. -/
inductive Fahrzeugart where
  | zugmaschine | kraftrad | kraftfahrzeugOhneSitz | kraftfahrzeugMitSitz
  deriving DecidableEq, Repr

/-- § 6 Abs 4 Satz 7: Darf bei A (A1, A2) oder F auch von außen überwacht werden? Bei Zugmaschine, Kraftrad oder Kraftfahrzeug ohne geeigneten Sitz für Beförderte. **Lesart:** ‚ohne geeigneten Sitz‘ bezieht sich nur auf das Kraftfahrzeug. Sonst sagt der Satz nichts.

* @key 10012725/p6/abs4/satz7 -/
def ueberwachungVonAussenErlaubt (tag : Datum) (k : Klasse) (fahrzeug : Fahrzeugart) : Wertung :=
  seit6 tag (if (k == .A || k == .A1 || k == .A2 || k == .F) && fahrzeug != .kraftfahrzeugMitSitz then .ja else .offen)

/-- § 6 Abs 4 Satz 8: Hat die Person neben dem Kandidaten die nötige Lenkberechtigung? Die beantragte Klasse, auch wenn sie in einer besessenen Klasse mitumfasst ist (§ 2 Abs 3 FSG, `FSG.Klassen.berechtigt`); für D genügt C, für F genügt B. Für D1 und DE mit C sagt der Satz nichts (`offen`).
    `besitz` nennt alle erteilten Klassen der Person.

* @key 10012725/p6/abs4/satz8 -/
def nebensitzerBerechtigt (tag : Datum) (antrag : Klasse) (besitz : List Klasse) : Wertung :=
  seit6 tag (if berechtigt besitz antrag || (antrag == .D && berechtigt besitz .C) || (antrag == .F && besitz.contains .B) then .ja
    else if (antrag == .D1 || antrag == .D1E || antrag == .DE) && berechtigt besitz .C then .offen else .nein)

/-- Teilnahme, Überwachung und Lenkberechtigung des Nebensitzers. -/
theorem fsgpv_mitfahren :
    teilnahmeGenuegt ⟨2026, 12, 28⟩ .B false true true false = .ja ∧ teilnahmeGenuegt ⟨2026, 12, 28⟩ .B false true false true = .nein ∧
    teilnahmeGenuegt ⟨2026, 12, 28⟩ .B true true false true = .ja ∧ teilnahmeGenuegt ⟨2026, 12, 28⟩ .B true true true false = .ja ∧ teilnahmeGenuegt ⟨2026, 12, 28⟩ .B true true false false = .nein ∧
    teilnahmeGenuegt ⟨2026, 12, 28⟩ .F false true false false = .ja ∧ teilnahmeGenuegt ⟨2026, 12, 28⟩ .B false false true true = .nein ∧
    ueberwachungVonAussenErlaubt ⟨2026, 12, 28⟩ .A .kraftrad = .ja ∧ ueberwachungVonAussenErlaubt ⟨2026, 12, 28⟩ .A .zugmaschine = .ja ∧ ueberwachungVonAussenErlaubt ⟨2026, 12, 28⟩ .F .kraftfahrzeugOhneSitz = .ja ∧
    ueberwachungVonAussenErlaubt ⟨2026, 12, 28⟩ .A .kraftfahrzeugMitSitz = .offen ∧ ueberwachungVonAussenErlaubt ⟨2026, 12, 28⟩ .B .kraftrad = .offen ∧
    nebensitzerBerechtigt ⟨2026, 12, 28⟩ .B [.B] = .ja ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .D [.C] = .ja ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .F [.B] = .ja ∧
    nebensitzerBerechtigt ⟨2026, 12, 28⟩ .B [.B, .BE] = .ja ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .C1 [.C] = .ja ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .C1E [.B, .C, .CE] = .ja ∧
    nebensitzerBerechtigt ⟨2026, 12, 28⟩ .C [.B] = .nein ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .B [.A] = .nein ∧
    nebensitzerBerechtigt ⟨2026, 12, 28⟩ .D1 [.C] = .offen ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .DE [.C] = .offen ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .D1E [.C] = .offen ∧
    nebensitzerBerechtigt ⟨2026, 12, 28⟩ .D [.CE] = .nein ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .D1 [.B] = .nein ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .CE [.C] = .nein ∧ nebensitzerBerechtigt ⟨2026, 12, 28⟩ .D [.C1] = .nein := by
  decide +kernel

/-! ## Falsche Weisung, Besprechung (Abs 5 und 6) -/

/-- § 6 Abs 5 Satz 6: Darf das Befolgen eines Auftrags zum verbotenen Verhalten zu Ungunsten gewertet werden? Nein. Sonst sagt der Satz nichts.

* @key 10012725/p6/abs5/satz6 -/
def zuUngunstenWertbar (tag : Datum) (auftragVerboten befolgt : Bool) : Wertung :=
  seit6 tag (if auftragVerboten && befolgt then .nein else .offen)

/-- § 6 Abs 6 Satz 5: Ist die Unterbrechung für die Besprechung zulässig (höchstens fünf Minuten)?

* @key 10012725/p6/abs6/satz5 -/
def besprechungZulaessig (tag : Datum) (minuten : Nat) : Wertung := seit6 tag (ofBool (decide (minuten ≤ 5)))

/-- § 6 Abs 6 Satz 5: Die Besprechung zählt nicht zur Fahrtdauer; genügt die Prüfungsfahrt ohne sie der Mindestdauer (`FSG.Pruefung.pruefungsfahrtGenuegt`)? Für AM regelt § 11 FSG keine Prüfungsfahrt (`offen`); für F nennt er keine Mindestdauer. Unmögliche Zahlen: `offen`.

* @key 10012725/p6/abs6/satz5 -/
def fahrtdauerGenuegt (tag : Datum) (k : Klasse) (gesamtMinuten besprechungMinuten : Nat) : Wertung :=
  if gesamtMinuten < besprechungMinuten || k == .AM then .offen
  else seit6 tag (ofBool (FSG.Pruefung.pruefungsfahrtGenuegt k (gesamtMinuten - besprechungMinuten)))

/-- § 6 Abs 6 Sätze 2 und 3: Ist der Fahrfehler anzurechnen? Ja, wenn der Kandidat im Gespräch die Zweifel des Prüfers nicht beseitigt, auch bei fehlendem Deutsch und Verzicht auf den Dolmetscher (Satz 3). Sonst sagt der Satz nichts.

* @key 10012725/p6/abs6/satz2
* @key 10012725/p6/abs6/satz3 -/
def fehlerAnzurechnen (tag : Datum) (zweifelBeseitigt : Wertung) : Wertung :=
  seit6 tag (match zweifelBeseitigt with | .nein => .ja | _ => .offen)

/-! ## Abbruch (Abs 9 und 10) -/

/-- Die fünf Gründe des Abs 9. -/
inductive Abbruchgrund where
  /-- Schwere Gefährdung oder nur durch Eingreifen verhindert. -/
  | gefaehrdung
  /-- Die Gefährdung hat sich ausgewirkt (Zusammenstoß). -/
  | zusammenstoss
  /-- Berechtigte Zweifel an der gesundheitlichen Eignung. -/
  | zweifelEignung
  /-- Der Kandidat verlangt es. -/
  | verlangen
  /-- Nur Klasse A: Sturz oder so schwere Fehler bei den Übungen. -/
  | sturzBeiUebung
  deriving DecidableEq, Repr

/-- § 6 Abs 9: Darf die Prüfung aus diesem Grund abgebrochen werden? Z 5 nur bei der Klasse A; **Lesart:** auch A1 und A2.

* @key 10012725/p6/abs9/satz1
* @key 10012725/p6/abs9/z1
* @key 10012725/p6/abs9/z2
* @key 10012725/p6/abs9/z3
* @key 10012725/p6/abs9/z4
* @key 10012725/p6/abs9/z5 -/
def abs9Grund (k : Klasse) : Abbruchgrund → Bool
  | .sturzBeiUebung => k == .A || k == .A1 || k == .A2
  | _ => true

/-- Die Lage nach Abs 9 und 10. -/
inductive Abbruchlage where
  | muss | darf | keinGrund | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 9 und 10: Ist abzubrechen (Abs 10, unzumutbar wegen unvorhergesehenen Ereignisses), darf abgebrochen werden (Abs 9) oder besteht kein Grund? Vor dem 1. Jänner 2016 `offen`.

* @key 10012725/p6/abs10/satz1 -/
def abbruchlage (tag : Datum) (k : Klasse) (gruende : List Abbruchgrund) (fortsetzungUnzumutbarWegenEreignis : Wertung) : Abbruchlage :=
  if Datum.lt tag ⟨2016, 1, 1⟩ then .offen
  else match fortsetzungUnzumutbarWegenEreignis with
    | .ja => .muss
    | .offen => if gruende.any (abs9Grund k) then .darf else .offen
    | .nein => if gruende.any (abs9Grund k) then .darf else .keinGrund

/-- Ist nach einem Abbruch die Wartezeit von zwölf Tagen abgelaufen? Ob sie für einen Abbruch überhaupt läuft, sagt der Text nicht: Wäre sie schon nach `FSG.Pruefung.wiederholungErlaubt` abgelaufen, ist das gleichgültig (`ja`), davor bleibt es `offen`. -/
def wartezeitNachAbbruchAbgelaufen (abbruch heute : Datum) : Wertung :=
  if FSG.Pruefung.wiederholungErlaubt abbruch heute = .ja then .ja else .offen

/-- Abbruch: Pflicht nur nach Abs 10, Kann nach Abs 9, Z 5 nur bei A; nur das Fahren im Verkehr erst nach Abs 10 mit abgelegten Teilen. Ein Abbruch am 10. Dezember 2026: am 23. Dezember ist die Wartezeit abgelaufen. -/
theorem fsgpv_abbruch_faelle :
    abbruchlage ⟨2026, 12, 28⟩ .B [] .ja = .muss ∧ abbruchlage ⟨2026, 12, 28⟩ .B [.verlangen] .nein = .darf ∧
    abbruchlage ⟨2026, 12, 28⟩ .B [.sturzBeiUebung] .nein = .keinGrund ∧ abbruchlage ⟨2026, 12, 28⟩ .A [.sturzBeiUebung] .nein = .darf ∧
    abbruchlage ⟨2026, 12, 28⟩ .B [] .nein = .keinGrund ∧ abbruchlage ⟨2026, 12, 28⟩ .B [] .offen = .offen ∧ abbruchlage ⟨2015, 12, 31⟩ .B [.verlangen] .ja = .offen ∧
    nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true true = .ja ∧ nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true false = .nein ∧ nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true false true = .nein ∧
    nurVerkehrWiederholbar ⟨2026, 12, 28⟩ false true true = .offen ∧
    wartezeitNachAbbruchAbgelaufen ⟨2026, 12, 10⟩ ⟨2026, 12, 22⟩ = .offen ∧ wartezeitNachAbbruchAbgelaufen ⟨2026, 12, 10⟩ ⟨2026, 12, 23⟩ = .ja ∧
    zuUngunstenWertbar ⟨2026, 12, 28⟩ true true = .nein ∧ zuUngunstenWertbar ⟨2026, 12, 28⟩ true false = .offen ∧ zuUngunstenWertbar ⟨2026, 12, 28⟩ false true = .offen ∧
    besprechungZulaessig ⟨2026, 12, 28⟩ 5 = .ja ∧ besprechungZulaessig ⟨2026, 12, 28⟩ 6 = .nein ∧
    fahrtdauerGenuegt ⟨2026, 12, 28⟩ .B 30 5 = .ja ∧ fahrtdauerGenuegt ⟨2026, 12, 28⟩ .B 29 5 = .nein ∧ fahrtdauerGenuegt ⟨2026, 12, 28⟩ .B 3 4 = .offen := by
  decide +kernel

/-! ## Mehrere Klassen (Abs 11 und 12) -/

/-- § 6 Abs 11 Sätze 1 und 2: Für welche Klassen ist ein vorläufiger Führerschein auszuhändigen? Für jede bestandene; vor 2016 `none`. Wurden nicht alle beantragten bestanden und wünscht der Kandidat keinen Führerschein (Sätze 3 und 4), sagt der Text nur, dass kein Kostenblatt auszuhändigen ist: `none`.

* @key 10012725/p6/abs11/satz1
* @key 10012725/p6/abs11/satz2
* @key 10012725/p6/abs11/satz3 -/
def vorlaeufigeFuehrerscheine (tag : Datum) (beantragt bestanden : List Klasse) (fuehrerscheinGewuenscht : Bool) : Option (List Klasse) :=
  if Datum.lt tag ⟨2016, 1, 1⟩ || !bestanden.all beantragt.contains then none
  else if beantragt.all bestanden.contains || fuehrerscheinGewuenscht then some bestanden
  else none

/-- § 6 Abs 11 Satz 6: Gilt der Antrag für die anderen Klassen als zurückgezogen? Sobald in diesem Fall (nicht alle bestanden) der Produktionsauftrag für den Führerschein der bestandenen Klasse erteilt wird. Ohne diesen Auftrag nach diesem Satz nicht.

* @key 10012725/p6/abs11/satz6 -/
def antragZurueckgezogen (tag : Datum) (nichtAlleBestanden produktionsauftragErteilt : Bool) : Wertung :=
  seit6 tag (ofBool (nichtAlleBestanden && produktionsauftragErteilt))

/-- § 6 Abs 12 Satz 3: Der vorläufige Führerschein enthält auch die schon besessenen Klassen.

* @key 10012725/p6/abs12/satz3 -/
def klassenImVorlaeufigen (bisher neu : List Klasse) : List Klasse := bisher ++ neu.filter (fun k => !bisher.contains k)

/-- Mehrere Klassen: A und B, nur B bestanden. -/
theorem fsgpv_mehrere_klassen :
    vorlaeufigeFuehrerscheine ⟨2026, 12, 28⟩ [.A, .B] [.B] true = some [.B] ∧ vorlaeufigeFuehrerscheine ⟨2026, 12, 28⟩ [.A, .B] [.B] false = none ∧
    vorlaeufigeFuehrerscheine ⟨2026, 12, 28⟩ [.B] [.B] false = some [.B] ∧ vorlaeufigeFuehrerscheine ⟨2026, 12, 28⟩ [.B] [.A] true = none ∧
    antragZurueckgezogen ⟨2026, 12, 28⟩ true true = .ja ∧ antragZurueckgezogen ⟨2026, 12, 28⟩ true false = .nein ∧ antragZurueckgezogen ⟨2026, 12, 28⟩ false true = .nein ∧
    klassenImVorlaeufigen [.B] [.A] = [.B, .A] ∧ klassenImVorlaeufigen [.B] [.B, .BE] = [.B, .BE] := by
  decide +kernel

/-- § 6 Abs 12 Satz 2: Hat der Prüfer den abgegebenen alten Führerschein rechtzeitig (binnen drei Tagen) bei der Behörde abgeliefert? **Lesart:** die Tage zählen ab dem Tag nach der Entgegennahme; ob ein freier letzter Tag rückt, ist offen. Ablieferung vor der Entgegennahme: `offen`.

* @key 10012725/p6/abs12/satz2 -/
def ablieferungRechtzeitig (entgegengenommen abgeliefert : Datum) : Wertung :=
  if Datum.lt abgeliefert entgegengenommen then .offen
  else seit6 entgegengenommen (inFristVerschiebungOffen (argKalender .offen) (Datum.plusTage entgegengenommen 3) abgeliefert)

/-- § 6 Abs 1a: Muss die Fahrschule einen Fahrprüfer anfordern? Ja, wenn sie eine Auslastung garantieren kann, die sechs B-Prüfungen oder vier C-Prüfungen entspricht; darunter (auch bei Mischungen) sagt der Satz nichts.

* @key 10012725/p6/abs1a -/
def beistellungAnzufordern (tag : Datum) (garantiertB garantiertC : Nat) : Wertung :=
  seit6 tag (if decide (6 ≤ garantiertB) || decide (4 ≤ garantiertC) then .ja else .offen)

/-- Drei Tage (Entgegennahme Montag, 7. Dezember 2026: Donnerstag zählt) und sechs B- oder vier C-Prüfungen, Fahrfehler. -/
theorem fsgpv_behoerdenwege :
    ablieferungRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 17⟩ = .ja ∧ ablieferungRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 18⟩ = .nein ∧
    ablieferungRechtzeitig ⟨2026, 12, 16⟩ ⟨2026, 12, 21⟩ = .offen ∧ ablieferungRechtzeitig ⟨2026, 12, 16⟩ ⟨2026, 12, 22⟩ = .nein ∧
    ablieferungRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 14⟩ = .ja ∧ ablieferungRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 13⟩ = .offen ∧ ablieferungRechtzeitig ⟨2015, 12, 31⟩ ⟨2016, 1, 2⟩ = .offen ∧
    beistellungAnzufordern ⟨2026, 12, 28⟩ 6 0 = .ja ∧ beistellungAnzufordern ⟨2026, 12, 28⟩ 0 4 = .ja ∧ beistellungAnzufordern ⟨2026, 12, 28⟩ 5 3 = .offen ∧
    fehlerAnzurechnen ⟨2026, 12, 28⟩ .nein = .ja ∧ fehlerAnzurechnen ⟨2026, 12, 28⟩ .ja = .offen ∧ fehlerAnzurechnen ⟨2026, 12, 28⟩ .offen = .offen ∧ fehlerAnzurechnen ⟨2015, 12, 31⟩ .nein = .offen := by
  decide +kernel

/-! ## Zulassung (§ 14) -/

/-- § 14 Abs 1: Ist zur Prüfung zuzulassen? Ohne Identitätsnachweis mit Lichtbildausweis nicht; mit ihm hängt es von den übrigen Voraussetzungen ab.

* @key 10012725/p14/abs1 -/
def identitaetErlaubtZulassung (tag : Datum) (lichtbildausweis : Bool) : Wertung :=
  seit ⟨2012, 7, 5⟩ tag (if lichtbildausweis then .offen else .nein)

/-- § 14 Abs 2: Ist die Voraussetzung der bestandenen praktischen Prüfung für das Zugfahrzeug erfüllt? BE: B; CE: C; C1E: C1 oder C; DE: D; D1E: D1 oder D. Andere Klassen: nicht betroffen (`ja`). **Lesart:** wer die Lenkberechtigung besitzt, hat die Prüfung bestanden.

* @key 10012725/p14/abs2 -/
def zugfahrzeugPruefungVorhanden (tag : Datum) (antrag : Klasse) (bestanden : List Klasse) : Wertung :=
  seit ⟨2012, 7, 5⟩ tag (ofBool
    (match antrag with
     | .BE => bestanden.contains .B
     | .CE => bestanden.contains .C
     | .C1E => bestanden.contains .C1 || bestanden.contains .C
     | .DE => bestanden.contains .D
     | .D1E => bestanden.contains .D1 || bestanden.contains .D
     | _ => true))

/-- Die Klassen, die § 14 Abs 3 nicht am selben Tag wie B zulässt. -/
def schwereKlassen : List Klasse := [.C1, .C, .C1E, .CE, .D1, .D, .D1E, .DE]

/-- § 14 Abs 3: Dürfen diese praktischen Prüfungen am selben Tag stattfinden? B nicht zusammen mit C(C1), CE(C1E), D(D1) oder DE(D1E); für andere Paarungen (etwa A oder BE) sagt der Absatz nichts.

* @key 10012725/p14/abs3 -/
def amSelbenTag (tag : Datum) (pruefungen : List Klasse) : Wertung :=
  seit ⟨2012, 7, 5⟩ tag (if pruefungen.contains .B && pruefungen.any schwereKlassen.contains then .nein else .offen)

/-- Zulassung an Fällen. -/
theorem fsgpv_zulassung_faelle :
    identitaetErlaubtZulassung ⟨2026, 12, 28⟩ false = .nein ∧ identitaetErlaubtZulassung ⟨2026, 12, 28⟩ true = .offen ∧
    zugfahrzeugPruefungVorhanden ⟨2026, 12, 28⟩ .BE [.B] = .ja ∧ zugfahrzeugPruefungVorhanden ⟨2026, 12, 28⟩ .BE [] = .nein ∧
    zugfahrzeugPruefungVorhanden ⟨2026, 12, 28⟩ .CE [.C1] = .nein ∧ zugfahrzeugPruefungVorhanden ⟨2026, 12, 28⟩ .C1E [.C] = .ja ∧ zugfahrzeugPruefungVorhanden ⟨2026, 12, 28⟩ .DE [.D1] = .nein ∧
    zugfahrzeugPruefungVorhanden ⟨2026, 12, 28⟩ .D1E [.D1] = .ja ∧ zugfahrzeugPruefungVorhanden ⟨2026, 12, 28⟩ .B [] = .ja ∧
    amSelbenTag ⟨2026, 12, 28⟩ [.B, .C] = .nein ∧ amSelbenTag ⟨2026, 12, 28⟩ [.B, .BE] = .offen ∧ amSelbenTag ⟨2026, 12, 28⟩ [.C, .CE] = .offen ∧ amSelbenTag ⟨2026, 12, 28⟩ [.B, .A] = .offen := by
  decide +kernel

/-! ## Grenzen -/

/-- Stichtage und die Regeln, die von der Klasse abhängen, über alle Klassen. -/
theorem fsgpv_praxis_grenzen :
    ablaufZulaessig ⟨2016, 1, 1⟩ [.fahrzeug, .uebungen, .verkehr] false .nein = .ja ∧
    abbruchlage ⟨2016, 1, 1⟩ .B [] .ja = .muss ∧
    vorlaeufigeFuehrerscheine ⟨2016, 1, 1⟩ [.B] [.B] true = some [.B] ∧ vorlaeufigeFuehrerscheine ⟨2015, 12, 31⟩ [.B] [.B] true = none ∧
    identitaetErlaubtZulassung ⟨2012, 7, 5⟩ false = .nein ∧ identitaetErlaubtZulassung ⟨2012, 7, 4⟩ false = .offen ∧
    zugfahrzeugPruefungVorhanden ⟨2012, 7, 5⟩ .BE [] = .nein ∧ zugfahrzeugPruefungVorhanden ⟨2012, 7, 4⟩ .BE [] = .offen ∧
    amSelbenTag ⟨2012, 7, 5⟩ [.B, .C] = .nein ∧ amSelbenTag ⟨2012, 7, 4⟩ [.B, .C] = .offen ∧
    ablaufZulaessig ⟨2026, 12, 28⟩ [.fahrzeug, .verkehr, .uebungen] false .nein = .nein ∧ fahrtdauerGenuegt ⟨2026, 12, 28⟩ .B 5 5 = .nein ∧
    fahrtdauerGenuegt ⟨2026, 12, 28⟩ .AM 60 0 = .offen ∧ fahrtdauerGenuegt ⟨2026, 12, 28⟩ .F 10 0 = .ja ∧
    alleUebungenDurchgefuehrt ⟨2026, 12, 28⟩ .AM 5 5 = .offen ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].filter mitAnhaenger = [.BE, .C1E, .CE, .D1E, .DE] ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].filter (fun k => messanlageNoetig ⟨2026, 12, 28⟩ k true == .ja) = [.A1, .A2, .A] ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].filter (fun k => ueberwachungVonAussenErlaubt ⟨2026, 12, 28⟩ k .kraftrad == .ja) = [.A1, .A2, .A, .F] ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].filter (fun k => abs9Grund k .sturzBeiUebung) = [.A1, .A2, .A] ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].filter (fun k => amSelbenTag ⟨2026, 12, 28⟩ [.B, k] == .nein) = [.C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE] ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].flatMap (fun k => ([.A, .C, .CE, .D, .DE].filter (fun b => b != k && nebensitzerBerechtigt ⟨2026, 12, 28⟩ k [b] == .ja)).map (fun b => (k, b))) =
      [(.AM, .A), (.AM, .C), (.AM, .CE), (.AM, .D), (.AM, .DE), (.A1, .A), (.A2, .A), (.BE, .CE), (.BE, .DE), (.C1, .C), (.C1E, .CE), (.D1, .D), (.D1E, .DE), (.D, .C), (.F, .C)] := by
  decide +kernel

end AustrianLawLean.FSGPV.Praxispruefung6
