import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GemeindeAbg.Ausgleichsabgaben

/-!
# Wiener Baumschutzgesetz: Bewilligung, Ersatzpflanzung und Ausgleichsabgabe (§§ 4 bis 9, 11a)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 13. Dezember 2026 (CC BY 4.0). Dokumentnummern:
§ 4 `LWI40016879`, § 5 `LWI40016880`, § 6 `LWI40016881`, § 7 `LWI40016882`, § 9 `LWI40016883` (bis 31. 12. 2026) und
`LWI40018471` (ab 1. 1. 2027, schon kundgemachte künftige Fassung; unterscheidet sich von der geltenden allein im Betrag des
Einheitssatzes), § 11a `LWI40005413`.

Zitate:
* **§ 4 Abs 1:** „Das Entfernen von Bäumen bedarf einer behördlichen Bewilligung. Die Bewilligung ist zu erteilen, wenn
  1. die Bäume die physiologische Altersgrenze nach Art und Standort erreicht oder überschritten haben oder sich in einem
  Zustand befinden, daß ihr Weiterbestand nicht mehr gesichert und daher die Entfernung geboten erscheint oder 2. ein Teil
  des auf einem Grundstück stockenden Baumbestandes im Interesse der Erhaltung des übrigen wesentlich wertvolleren
  Bestandes entfernt werden muß (Pflegemaßnahmen) oder 3. die Bäume durch ihren Wuchs oder Zustand den Bestand von
  baulichen Anlagen, fremdes Eigentum oder die körperliche Sicherheit von Personen gefährden und keine andere zumutbare
  Möglichkeit der Gefahrenabwehr gegeben ist oder 4. bei Bauvorhaben ohne die Entfernung von Bäumen die Bebauung“ […]
  „nicht zur Gänze möglich ist, wobei jedoch in den Bauklassen I und II bei offener oder gekuppelter Bauweise, wenn keine
  Baufluchtlinien festgesetzt sind, die Gebäude und baulichen Anlagen so zu situieren sind, daß grundsätzlich höchstens
  20 v. H. der durch dieses Gesetz geschützten Bäume entfernt werden müssen oder 5. bei anderen als in Z. 4 genannten
  Bauvorhaben, Straßen-, Verkehrs- oder sonstigen Projekten das öffentliche Interesse an der Verwirklichung des Vorhabens
  oder Projektes das Interesse an der Erhaltung des Baumbestandes bedeutend überwiegt oder 6. der Grundeigentümer
  (Bauberechtigte) eine ihm auf Grund zwingender gesetzlicher Vorschriften unmittelbar obliegende Verpflichtung oder
  behördliche Anordnungen ohne die Entfernung von Bäumen nicht erfüllen könnte.“
* **§ 4 Abs 3 Satz 2:** „Die Entfernung dieser Bäume ist dem Magistrat mindestens 2 Wochen vor ihrer Durchführung
  unter Bekanntgabe von Zahl, Art, Stammumfang (gemessen in 1 m Höhe vom Beginn der Wurzelverzweigung) und Standort
  der zu entfernenden Bäume anzuzeigen.“ (Bäume, die nach dem Wiener Pflanzenschutzgesetz oder der Unionsliste invasiver
  Arten entfernt werden müssen; dafür braucht es keine Bewilligung, Satz 1.)
* **§ 5 Abs 5 und 6:** „Mit der Entfernung von Bäumen darf erst dann begonnen werden, wenn der Bescheid im Sinne des
  Abs. 3 in seinem vollen Umfang rechtskräftig geworden ist.“ „Wird die bewilligte Baumentfernung nicht innerhalb von zwei
  Jahren nach Rechtskraft des Bewilligungsbescheides durchgeführt, erlischt die erteilte Bewilligung. Darauf ist im
  Bescheid hinzuweisen. Der Magistrat kann in begründeten Fällen im Bescheid davon abweichende Fristen festsetzen.“
* **§ 6 Abs 1 und 2:** „Wird die Entfernung eines Baumes bewilligt, so ist - ausgenommen im Falle des § 4 Abs. 1 Z. 2 -
  nach Maßgabe der folgenden Bestimmungen eine Ersatzpflanzung durchzuführen.“ „Das Ausmaß der Ersatzpflanzung bestimmt
  sich derart, dass pro angefangenen 15 cm Stammumfang des zu entfernenden Baumes, gemessen in 1 m Höhe vom Beginn der
  Wurzelverzweigung, ein mittel- bis großkroniger Ersatzbaum mittlerer Baumschulenqualität (16 bis 18 cm Stammumfang) zu
  pflanzen ist. In den Fällen des § 4 Abs. 1 Z 1, 3 und 6 sind Ersatzbäume im Verhältnis 1:1 zu pflanzen, wobei im Falle
  des § 4 Abs. 1 Z 6 der Magistrat von der Vorschreibung der Ersatzpflanzung Abstand nehmen kann.“
* **§ 6 Abs 2a:** „Der Magistrat kann – je nach den örtlichen Möglichkeiten – anstelle von jeweils zwei vorzuschreibenden
  Ersatzbäumen die Pflanzung eines mittel- bis großkronigen Ersatzbaumes mit einem Stammumfang von 25 bis 30 cm
  vorschreiben.“
* **§ 7 Abs 3:** „Die Pflicht zur Ersatzpflanzung gilt erst dann als erfüllt, wenn diese durch zehn Jahre hindurch keine
  Anzeichen von Schädigungen aufweist. Ist dies nicht der Fall, ist eine nochmalige Ersatzpflanzung nach den
  Bestimmungen des § 6 vorzuschreiben.“
* **§ 9 Abs 3 bis 3b** (Auszug): „Die Ausgleichsabgabe ergibt sich aus dem Produkt des Einheitssatzes und jener Zahl der
  Bäume, um die nach den bescheidmäßigen Feststellungen gemäß § 6 Abs. 5 die Zahl der Ersatzpflanzungen (Umpflanzungen)
  hinter der gesetzlich geforderten Zahl zurückbleibt. Der Einheitssatz beträgt 5.000 Euro.“ (Fassung bis 31. 12. 2026; ab
  1. 1. 2027: „Der Einheitssatz beträgt 5.230 Euro.“, `LWI40018471`) „(3a) Der Magistrat hat die Ausgleichsabgabe gemäß
  § 9 Abs. 3 anzuheben bzw. zu verringern, wenn sich der“ […] „Verbraucherpreisindex 2020 (VPI 2020)“ […] „erstmalig seit
  1. Jänner 2025 und in weiterer Folge seit der letzten Änderung der Abgabe zum Stichtag 30. Juni eines Jahres um
  mindestens 3 % (Schwellenwert) erhöht oder vermindert hat. (3b) Die Valorisierung erfolgt im Ausmaß der Änderung des in
  Abs. 3a angeführten Indexes zum Stichtag 30. Juni, wobei der sich daraus ergebende Betrag unter ausschließlicher
  Berücksichtigung von zwei Dezimalstellen auf 10 Cent aufgerundet wird. Die Anpassung tritt mit Beginn des der
  Indexanpassung nachfolgenden 1. Jänner in Kraft.“
* **§ 9 Abs 5 Satz 1 und 2:** „Erlischt die Bewilligung nach diesem Gesetz durch ausdrücklichen Verzicht, so steht ein
  Anspruch auf zinsenfreie Erstattung des entrichteten Abgabebetrages zu. Der Anspruch auf Erstattung geht unter, wenn er
  nicht spätestens bis zum Ablauf des Kalenderjahres geltend gemacht wird, das auf den Verzicht folgt.“
* **§ 11a:** „Das Entfernen der Bäume ist bei Bewilligungen gemäß § 4 Abs. 1 Z 4 erst nach dem Einlangen der
  Baubeginnsanzeige (§ 124 Abs. 2 Bauordnung für Wien) bei der Baubehörde zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS).

## Rechtsprechung

Abgefragt am 25. 12. 2026 unter dem RIS-Normnamen: `ris.py judikatur "BaumschutzG Wr"` bei `Vwgh` (76 Treffer, Rechtssätze
gelesen), `Vfgh` (4), `Lvwg` (43, nur gezählt) und `Justiz` (0). Die frühere Abfrage mit dem Titel „Wiener Baumschutzgesetz“
hatte nichts gefunden.

* VwGH 25. 3. 1985, 85/10/0040, ECLI:AT:VWGH:1985:1985100040.X01: Bei Vorliegen der Voraussetzungen des § 4 Abs 1 besteht ein
  Rechtsanspruch des Antragstellers auf die Bewilligung (trägt die Lesart zu `anspruch`).
* VwGH 3. 9. 2001, 2000/10/0109, ECLI:AT:VWGH:2001:2000100109.X04: Ob eine Bewilligung erteilt hätte werden können, ist
  unerheblich; es zählt, ob sie erteilt war.
* VwGH 24. 2. 1986, 86/10/0017, ECLI:AT:VWGH:1986:1986100017.X01: Eine Auflage einer eisenbahnrechtlichen Baubewilligung ist
  keine „behördliche Anordnung“ im Sinn des § 4 Abs 1 Z 6 (Frage der Wertung `z6`).

Weitere Entscheidungen zu Ersatzpflanzung, Abgabe und Verfahren: `WrBaumSchG.Ersatz`, `.Abgabe`, `.Verfahren`.

## Befunde

* **Ersatzpflanzung nach angefangenen 15 cm (`ersatz_angefangene_15`, `ersatz_grenze_15_16`):** Je Baum ist die Zahl `n`
  der Ersatzbäume bei Z 4 und Z 5 die kleinste Zahl mit `Umfang ≤ 15 · n`; 15 cm verlangen einen, 16 cm zwei, 40 cm
  (die Schutzgrenze) drei Ersatzbäume. Das Modell stimmt mit der Rechnung in `GemeindeAbg.Ausgleichsabgaben`
  überein (`ersatz_z4_wie_gemeindeabg`).
* **1:1 ist nie mehr als die Staffel (`z1_nie_mehr_als_z4`):** Bei Umfang ab 1 cm verlangt § 6 Abs 2 Satz 2 (Z 1, 3, 6)
  höchstens so viele Ersatzbäume wie Satz 1 (Z 4, 5).
* **Ausgleichsabgabe (`abgabe_monoton`, `abgabe_antimonoton`, `abgabe_null_bei_voller_ersatzpflanzung`):** Der Betrag wächst mit der Zahl der
  geforderten und sinkt mit der Zahl der gepflanzten Ersatzbäume; bei voller Ersatzpflanzung ist er null.
* **Der Einheitssatz hat zwei Fassungen (`einheitssatz_wechsel`):** 5.000 Euro bis 31. 12. 2026, 5.230 Euro ab
  1. 1. 2027 (zwei RIS-Dokumente). Das Modell wendet auf einen Stichtag den Wortlaut dieses Tages an; ob der
  Bescheid mit einem anderen Betrag zu rechnen ist, hängt von der Kundmachung (Abs 3c) und dem Bescheid ab.
* **Die Valorisierung rundet zweimal (`aufrunden10_eigenschaften`, `valorisiert_beispiel`):** Der Betrag in Cent wird auf zwei
  Dezimalstellen (ganze Cent) abgeschnitten und auf volle 10 Cent aufgerundet (Lesart).
* **Der Schwellenwert gilt für beide Richtungen und ist inklusive (`schwelle_grenze`):** Bei einem Index von 1.000
  genügen 1.030 (+3 %) oder 970 (−3 %), nicht 1.029 oder 971.
* **Fristen (`erlischt_grenze`, `ersatz_erfuellt_grenze`, `erstattung_grenze`, `anzeige_grenze`):** Die Bewilligung
  erlischt, wenn die Entfernung nicht binnen zwei Jahren ab Rechtskraft erfolgt; der Erstattungsanspruch endet mit dem
  Ablauf des Kalenderjahres nach dem Verzicht; die Anzeige nach § 4 Abs 3 muss mindestens 14 Tage vorher erfolgen.

**Annahmen und Lesarten:**
* *Lesart (§ 4 Abs 1):* „Die Bewilligung ist zu erteilen, wenn …“ gibt bei Vorliegen eines Grundes einen Anspruch;
  das Modell sagt **nicht**, dass ohne Grund die Bewilligung zu versagen wäre (`Anspruch.keinAnspruchAusAbs1`).
* *Lesart (Z 4, 20 v. H.):* Die Vorgabe „grundsätzlich höchstens 20 v. H.“ ist als Richtwert der Situierung
  modelliert (`innerhalbZwanzigProzent`), nicht als zwingende Grenze der Bewilligung.
* *Lesart (§ 4 Abs 3 Satz 2):* „mindestens 2 Wochen vor“ als Rückwärtsfrist: Anzeige und Durchführung sind mindestens 14 Tage
  auseinander (`anzeige + 14 ≤ durchführung`); die Zählung steht nicht im Wortlaut. Die zentrale Regel für ein Fristende an einem
  freien Tag (`Grundlagen.Fristende`) wird hier nicht angewandt: Es handelt sich um eine Rückwärtsfrist und um eine Erlöschensfrist, für die
  das nicht geklärt ist.
* *Lesart (§ 5 Abs 5, Tag der Rechtskraft):* Am Tag der Rechtskraft selbst gilt die Entfernung als zulässig; der Wortlaut nennt
  keine Uhrzeit.
* *Lesart (Abs 6 Satz 1):* „innerhalb von zwei Jahren nach Rechtskraft“ endet am Tag, der nach der Klemmregel
  `Datum.plusJahre` zwei Jahre nach der Rechtskraft liegt; eine Verschiebung bei Samstag, Sonntag oder Feiertag wird nicht
  gerechnet (ob sie für diese Frist gilt, ist ungeklärt).
* *Lesart (§ 7 Abs 3):* „durch zehn Jahre hindurch“ ist erst mit Ablauf des Tages voll, der nach `Datum.plusJahre` zehn Jahre nach
  der Pflanzung liegt (gleiche Zählung wie bei § 5 Abs 6); erfüllt ist die Pflicht also ab dem Folgetag. Ein Anzeichen von Schädigung innerhalb dieser Zeit führt zur nochmaligen Vorschreibung.
* *Lesart (§ 6 Abs 2a):* Bei ungerader Zahl bleibt ein Ersatzbaum der Regelgröße (16 bis 18 cm) übrig.
* *Lesart (§ 9 Abs 3b):* „unter ausschließlicher Berücksichtigung von zwei Dezimalstellen auf 10 Cent aufgerundet“ heißt:
  zuerst auf ganze Cent abschneiden, dann auf ein Vielfaches von 10 Cent aufrunden.
* Die Indexzahlen des VPI 2020 sind Eingabe; die Beispiele rechnen mit erfundenen Indexzahlen, nicht mit amtlichen.
* Die Zuordnung zu den Ziffern des § 4 Abs 1 (`Ersatzgrund`) nimmt an, dass der Bescheid auf genau einem Grund beruht.

## Nicht modelliert

* § 5 Abs 6 Satz 3 (der Magistrat kann im Bescheid abweichende Fristen setzen; `lage` rechnet nur die zwei Jahre), § 6 Abs 2a als
  Ermessen (nur die Rechnung; ob je Baum oder je Bescheid gezählt wird, ist offen: `nachAbs2a` rechnet je gegebener Zahl), § 9
  Abs 2, § 12, § 19 Abs 3 (Verfahren, die beim Inkrafttreten der Novelle LGBl. Nr. 48/1998 anhängig waren).
* Inhalt von Antrag und Bescheid (§ 5 Abs 2 und 3), die Beurteilung der Gründe des § 4 Abs 1 (nur als Wertung), Zuständigkeit und
  Beschwerden (§§ 16, 17).
* Übrige Stellen in `WrBaumSchG.Ersatz`, `WrBaumSchG.Abgabe` und `WrBaumSchG.Verfahren`.
* **Frühere Fassungen:** `ersatz`, `nachAbs2a` und `ersatzStand` rechnen nach der Fassung ab 15. 1. 2024 (Abs 2a und die zehn
  Jahre gab es davor nicht: `Ersatz.standAm`, `Ersatz.ersatzbaumUmfang`). `einheitssatz` kennt keine Valorisierung nach 2027
  (`Abgabe.satzAm` gibt ab 2028 `none`).
* Kundmachung und Rückwirkung der Valorisierung nach Abs 3c stehen in `WrBaumSchG.Abgabe.kundmachungWirkung`.
* Die Fristverschiebung bei Samstag, Sonntag und Feiertag in den Funktionen dieses Moduls (`erstattungRechtzeitig` vergleicht
  nur Jahre; die Verschiebung nach § 108 Abs 3 BAO rechnet `WrBaumSchG.Abgabe.erstattung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7, 9, 11a Wiener Baumschutzgesetz | `ersatz_angefangene_15`, `ersatz_z4_wie_gemeindeabg`, `einheitssatz_wechsel`, `anspruch_monoton`

namespace AustrianLawLean.WrBaumSchG.Bewilligung

open Grundlagen.Wertung Grundlagen Grundlagen.WertungSchnittstelle

/-! ## § 4 Abs 1: Gründe der Bewilligung -/

/-- Die sechs Gründe des § 4 Abs 1 als Wertungen. Alle Felder sind Pflichtfelder. -/
structure Gruende where
  /-- Z 1: Altersgrenze erreicht oder Weiterbestand nicht mehr gesichert. -/
  z1 : Wertung
  /-- Z 2: Pflegemaßnahme im Interesse des wesentlich wertvolleren Restbestandes. -/
  z2 : Wertung
  /-- Z 3: Gefährdung von baulichen Anlagen, fremdem Eigentum oder Personen ohne andere zumutbare Abwehr. -/
  z3 : Wertung
  /-- Z 4: Bebauung des Bauplatzes sonst nicht zur Gänze möglich. -/
  z4 : Wertung
  /-- Z 5: öffentliches Interesse am Vorhaben überwiegt bedeutend. -/
  z5 : Wertung
  /-- Z 6: zwingende gesetzliche Verpflichtung oder behördliche Anordnung ohne Entfernung nicht erfüllbar. -/
  z6 : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 4 Abs 1 Satz 2: Anspruch auf Bewilligung, oder kein Anspruch aus Abs 1, oder offen.
    „Kein Anspruch aus Abs 1“ heißt **nicht**, dass die Bewilligung zu versagen wäre. -/
inductive Anspruch where
  /-- Mindestens ein Grund trifft zu: Die Bewilligung ist zu erteilen. -/
  | anspruch
  /-- Kein Grund trifft zu (Lesart: Abs 1 gibt dann keinen Anspruch). -/
  | keinAnspruchAusAbs1
  /-- Es steht nicht fest, ob ein Grund zutrifft. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 2: Anspruch auf Bewilligung, wenn Z 1 oder Z 2 oder … oder Z 6 zutrifft. Ein feststehender Grund
    schlägt offene andere. -/
def anspruch (g : Gruende) : Anspruch :=
  match Wertung.oder g.z1 (Wertung.oder g.z2 (Wertung.oder g.z3 (Wertung.oder g.z4 (Wertung.oder g.z5 g.z6)))) with
  | .ja => .anspruch
  | .nein => .keinAnspruchAusAbs1
  | .offen => .offen

/-- `Anspruch` als flacher Ergebnistyp mit dem Offen-Ausgang `Anspruch.offen`. -/
instance : Verfeinerbar Anspruch := Verfeinerbar.flach Anspruch.offen

/-- Verfeinerung der Gründe feldweise. -/
instance : Verfeinerbar Gruende :=
  ⟨fun a b => Wertung.Verfeinert a.z1 b.z1 ∧ Wertung.Verfeinert a.z2 b.z2 ∧ Wertung.Verfeinert a.z3 b.z3 ∧
      Wertung.Verfeinert a.z4 b.z4 ∧ Wertung.Verfeinert a.z5 b.z5 ∧ Wertung.Verfeinert a.z6 b.z6,
   fun a => a.z1 ≠ .offen ∧ a.z2 ≠ .offen ∧ a.z3 ≠ .offen ∧ a.z4 ≠ .offen ∧ a.z5 ≠ .offen ∧ a.z6 ≠ .offen⟩

/-- § 4 Abs 1 Z 4, **Richtwert (Lesart):** In den Bauklassen I und II sind Gebäude so zu situieren, dass „grundsätzlich
    höchstens 20 v. H. der durch dieses Gesetz geschützten Bäume entfernt werden müssen“: `entfernt` von `gesamt`
    geschützten Bäumen, ganzzahlig als `100 · entfernt ≤ 20 · gesamt` geprüft. -/
def innerhalbZwanzigProzent (entfernt gesamt : Nat) : Bool := decide (100 * entfernt ≤ 20 * gesamt)

/-- Befund: Jeder Grund allein gibt den Anspruch, auch wenn alle anderen offen sind. -/
theorem ein_grund_genuegt (g : Gruende)
    (h : g.z1 = .ja ∨ g.z2 = .ja ∨ g.z3 = .ja ∨ g.z4 = .ja ∨ g.z5 = .ja ∨ g.z6 = .ja) :
    anspruch g = .anspruch := by
  obtain ⟨a, b, c, d, e, f⟩ := g
  simp only at h
  revert h
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- Befund: `anspruch` ist monoton: Wer einen offenen Grund entscheidet, ändert kein entschiedenes Ergebnis
    (Schnittstelle `WertungSchnittstelle.Monoton`). -/
theorem anspruch_monoton : Monoton anspruch := by
  intro a b ⟨h1, h2, h3, h4, h5, h6⟩
  have hm := Wertung.oder_mono h1 (Wertung.oder_mono h2 (Wertung.oder_mono h3
    (Wertung.oder_mono h4 (Wertung.oder_mono h5 h6))))
  unfold anspruch
  generalize Wertung.oder a.z1 (Wertung.oder a.z2 (Wertung.oder a.z3 (Wertung.oder a.z4 (Wertung.oder a.z5 a.z6)))) = w at hm
  generalize Wertung.oder b.z1 (Wertung.oder b.z2 (Wertung.oder b.z3 (Wertung.oder b.z4 (Wertung.oder b.z5 b.z6)))) = w' at hm
  cases w <;> cases w' <;> simp_all [Wertung.Verfeinert, Verfeinerbar.Verfeinert]

/-- Nicht-Leerheit: alle drei Ausgänge. -/
example :
    anspruch ⟨.nein, .nein, .ja, .nein, .offen, .nein⟩ = .anspruch ∧
    anspruch ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ = .keinAnspruchAusAbs1 ∧
    anspruch ⟨.nein, .offen, .nein, .nein, .nein, .nein⟩ = .offen := by
  decide

/-- Befund (Richtwert Z 4, „grundsätzlich“): Bei 5 geschützten Bäumen liegt einer, nicht zwei innerhalb des Richtwerts; bei 100 genau 20,
    nicht 21. -/
theorem zwanzig_prozent_grenze :
    innerhalbZwanzigProzent 1 5 = true ∧ innerhalbZwanzigProzent 2 5 = false ∧
    innerhalbZwanzigProzent 20 100 = true ∧ innerhalbZwanzigProzent 21 100 = false := by
  decide

/-! ## § 6: Ersatzpflanzung -/

/-- Auf welche Ziffer des § 4 Abs 1 sich die Bewilligung im Bescheid stützt (Annahme: auf genau eine). -/
inductive Ersatzgrund where
  | z1 | z2 | z3 | z4 | z5 | z6
  deriving DecidableEq, Repr

/-- Das Ausmaß der Ersatzpflanzung für einen Baum. -/
inductive Ersatz where
  /-- Keine Ersatzpflanzung (§ 6 Abs 1: Z 2). -/
  | keine
  /-- Genau diese Zahl von Ersatzbäumen. -/
  | genau (n : Nat)
  /-- Diese Zahl von Ersatzbäumen, doch kann der Magistrat von der Vorschreibung Abstand nehmen (Z 6). -/
  | hoechstens (n : Nat)
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 2: Ersatzbäume für einen Baum mit `umfangCm` Stammumfang (gemessen in 1 m Höhe): Z 2 keine; Z 1, 3 im
    Verhältnis 1:1; Z 6 im Verhältnis 1:1, doch kann der Magistrat Abstand nehmen; Z 4, 5 je angefangene 15 cm einer. -/
def ersatz (g : Ersatzgrund) (umfangCm : Nat) : Ersatz :=
  match g with
  | .z2 => .keine
  | .z1 | .z3 => .genau 1
  | .z6 => .hoechstens 1
  | .z4 | .z5 => .genau ((umfangCm + 14) / 15)

/-- Die Höchstzahl der Ersatzbäume (bei Z 6 ohne Abstandnahme). -/
def Ersatz.hoechstzahl : Ersatz → Nat
  | .keine => 0
  | .genau n | .hoechstens n => n

/-- § 6 Abs 2a, **Lesart:** Wird anstelle von jeweils zwei Ersatzbäumen ein Baum mit 25 bis 30 cm Stammumfang
    vorgeschrieben, sinkt die Zahl der Pflanzungen von `n` auf `n / 2 + n % 2` (ein ungerader bleibt Regelgröße). -/
def nachAbs2a (n : Nat) : Nat := n / 2 + n % 2

/-- Befund: Bei Z 4 und Z 5 ist die Zahl der Ersatzbäume die Zahl der angefangenen 15 cm: Ein Baum mit Umfang `u ≥ 1` braucht
    `n` Ersatzbäume mit `15 · (n − 1) < u ≤ 15 · n`. -/
theorem ersatz_angefangene_15 (u : Nat) (hu : 1 ≤ u) :
    (∃ n, ersatz .z4 u = .genau n ∧ 15 * n - 15 < u ∧ u ≤ 15 * n) ∧
    (∃ n, ersatz .z5 u = .genau n ∧ 15 * n - 15 < u ∧ u ≤ 15 * n) := by
  exact ⟨⟨(u + 14) / 15, rfl, by omega, by omega⟩, ⟨(u + 14) / 15, rfl, by omega, by omega⟩⟩

/-- Befund: Genau auf der Grenze: 15 cm einen Ersatzbaum, 16 cm zwei; 30 cm zwei, 31 cm drei; die Schutzgrenze von 40 cm
    verlangt drei. -/
theorem ersatz_grenze_15_16 :
    ersatz .z4 15 = .genau 1 ∧ ersatz .z4 16 = .genau 2 ∧ ersatz .z4 30 = .genau 2 ∧
    ersatz .z4 31 = .genau 3 ∧ ersatz .z5 40 = .genau 3 := by
  decide

/-- Befund: Die Ersatzzahl für Z 4 stimmt mit `GemeindeAbg.Ausgleichsabgaben.wienErsatzbaeume` überein. -/
theorem ersatz_z4_wie_gemeindeabg (u : Nat) :
    ersatz .z4 u = .genau (GemeindeAbg.Ausgleichsabgaben.wienErsatzbaeume u) := rfl

/-- Befund: Ab 1 cm Stammumfang verlangt das Verhältnis 1:1 (Z 1, 3, 6) nie mehr Ersatzbäume als die Staffel (Z 4, 5). -/
theorem z1_nie_mehr_als_z4 (u : Nat) (hu : 1 ≤ u) :
    (∀ g, g = .z1 ∨ g = .z3 ∨ g = .z6 → ∀ h, h = .z4 ∨ h = .z5 →
      (ersatz g u).hoechstzahl ≤ (ersatz h u).hoechstzahl) := by
  intro g hg h hh
  rcases hg with rfl | rfl | rfl <;> rcases hh with rfl | rfl <;>
    simp [ersatz, Ersatz.hoechstzahl] <;> omega

/-- Befund: Die Staffel wächst mit dem Umfang. -/
theorem ersatz_monoton (u v : Nat) (h : u ≤ v) :
    (ersatz .z4 u).hoechstzahl ≤ (ersatz .z4 v).hoechstzahl := by
  simp [ersatz, Ersatz.hoechstzahl]
  omega

/-- Nicht-Leerheit: jeder Ausgang von `ersatz` (Z 6 mit Abstandnahme, Z 2 keine). -/
example :
    ersatz .z2 80 = .keine ∧ ersatz .z3 80 = .genau 1 ∧ ersatz .z6 80 = .hoechstens 1 ∧
    ersatz .z4 80 = .genau 6 := by
  decide

/-- Befund (Abs 2a): Aus 6 Ersatzbäumen werden 3, aus 5 werden 3; nie mehr als vorgeschrieben. -/
theorem abs2a_beispiel_und_grenze :
    nachAbs2a 6 = 3 ∧ nachAbs2a 5 = 3 ∧ ∀ n, nachAbs2a n ≤ n := by
  refine ⟨rfl, rfl, fun n => ?_⟩
  unfold nachAbs2a
  omega

/-! ## § 9: Ausgleichsabgabe -/

/-- § 9 Abs 3: Einheitssatz in Cent nach dem Wortlaut der am Stichtag geltenden Fassung: 5.000 Euro bis zum 31. 12. 2026
    (`LWI40016883`, Fassung LGBl. Nr. 19/2024, in Kraft ab 15. 1. 2024), 5.230 Euro ab 1. 1. 2027 (`LWI40018471`). Für Stichtage vor
    dem 15. 1. 2024 ist die damalige Fassung nicht modelliert: `none` (nicht „5.000 Euro“). Spätere Valorisierungen (Abs 3a, 3b) sind
    nicht enthalten. -/
def einheitssatz (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2024, 1, 15⟩ then none
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then some 500000 else some 523000

/-- § 9 Abs 3: Ausgleichsabgabe in Cent: Einheitssatz mal Zahl der Bäume, um die die Ersatzpflanzungen hinter der
    geforderten Zahl zurückbleiben. -/
def abgabe (satz gefordert gepflanzt : Nat) : Nat := satz * (gefordert - gepflanzt)

/-- Befund: Die Fassungen wechseln mit dem 1. 1. 2027: Am 31. 12. 2026 gelten 5.000 Euro, am 1. 1. 2027 5.230 Euro. -/
theorem einheitssatz_wechsel :
    einheitssatz ⟨2026, 12, 31⟩ = some 500000 ∧ einheitssatz ⟨2027, 1, 1⟩ = some 523000 ∧
    einheitssatz ⟨2024, 1, 14⟩ = none ∧ einheitssatz ⟨2024, 1, 15⟩ = some 500000 := by
  decide

/-- Befund: Der Betrag wächst mit der Zahl der geforderten Bäume. -/
theorem abgabe_monoton (satz : Nat) {g g' : Nat} (p : Nat) (h : g ≤ g') : abgabe satz g p ≤ abgabe satz g' p := by
  unfold abgabe
  exact Nat.mul_le_mul_left _ (by omega)

/-- Befund: Der Betrag sinkt mit jedem weiteren gepflanzten Ersatzbaum (nie höher). -/
theorem abgabe_antimonoton (satz g : Nat) {p p' : Nat} (h : p ≤ p') : abgabe satz g p' ≤ abgabe satz g p := by
  unfold abgabe
  exact Nat.mul_le_mul_left _ (by omega)

/-- Befund: Wurden mindestens so viele Ersatzbäume gepflanzt wie gefordert, ist die Abgabe null. -/
theorem abgabe_null_bei_voller_ersatzpflanzung (satz g p : Nat) (h : g ≤ p) : abgabe satz g p = 0 := by
  unfold abgabe
  simp [Nat.sub_eq_zero_of_le h]

/-- Beispiel: Ein Baum mit 80 cm Umfang (Z 4) braucht 6 Ersatzbäume; fehlen 2, kostet das 2 mal 5.230 Euro ab 2027. -/
example : (einheitssatz ⟨2027, 3, 1⟩).map (abgabe · 6 4) = some 1046000 ∧
    (einheitssatz ⟨2026, 3, 1⟩).map (abgabe · 6 4) = some 1000000 := by
  decide

/-- § 9 Abs 3a: Ist die Änderung des Index zwischen Basis `alt` und Stichtag-Wert `neu` mindestens 3 % (Erhöhung oder
    Verminderung)? Ganzzahlig: `100 · neu ≥ 103 · alt` oder `100 · neu ≤ 97 · alt`. -/
def schwelleErreicht (alt neu : Nat) : Bool := decide (103 * alt ≤ 100 * neu) || decide (100 * neu ≤ 97 * alt)

/-- § 9 Abs 3b, **Lesart:** Auf 10 Cent aufrunden (Betrag in Cent). -/
def aufrunden10 (cent : Nat) : Nat := (cent + 9) / 10 * 10

/-- § 9 Abs 3b, **Lesart:** Valorisierter Betrag in Cent: Basis mal Index neu durch Index alt, auf ganze Cent abgeschnitten
    („zwei Dezimalstellen“), auf 10 Cent aufgerundet. -/
def valorisiert (basisCent alt neu : Nat) : Nat := aufrunden10 (basisCent * neu / alt)

/-- Befund: Die Schwelle ist inklusive und gilt in beide Richtungen. -/
theorem schwelle_grenze :
    schwelleErreicht 1000 1030 = true ∧ schwelleErreicht 1000 1029 = false ∧
    schwelleErreicht 1000 970 = true ∧ schwelleErreicht 1000 971 = false := by
  decide

/-- Befund: Aufrunden ergibt ein Vielfaches von 10, nicht unter dem Betrag und weniger als 10 darüber. -/
theorem aufrunden10_eigenschaften (x : Nat) :
    aufrunden10 x % 10 = 0 ∧ x ≤ aufrunden10 x ∧ aufrunden10 x < x + 10 := by
  unfold aufrunden10
  omega

/-- Befund (Rechenbeispiel mit erfundenen Indexzahlen, keine amtlichen): Basis 5.000 Euro, Index 1.000 auf 1.046 ergibt
    5.230 Euro; bei Index 997 auf 1.031 ergibt die Rechnung 5.170,51… Euro (517.051 Cent abgeschnitten), aufgerundet 5.170,60 Euro. -/
theorem valorisiert_beispiel :
    valorisiert 500000 1000 1046 = 523000 ∧ valorisiert 500000 997 1031 = 517060 := by
  decide

/-! ## Fristen und Zeitpunkte -/

/-- Zustand einer bewilligten Baumentfernung an einem Tag. -/
inductive Lage where
  /-- Der Bescheid ist noch nicht rechtskräftig: Beginn verboten (§ 5 Abs 5). -/
  | nochNichtRechtskraeftig
  /-- Nach § 5 Abs 5 und 6 nicht ausgeschlossen (§ 11a und der Inhalt des Bescheids sind nicht eingerechnet). -/
  | zulaessig
  /-- Die Bewilligung ist erloschen (§ 5 Abs 6). -/
  | erloschen
  deriving DecidableEq, Repr

/-- § 5 Abs 5 und 6 (Lesart zu den Tagen siehe Dateikopf): Lage der Bewilligung am Tag `am`, wenn der Bescheid am
    `rechtskraft` rechtskräftig wurde und, falls der Bescheid nichts anderes sagt, zwei Jahre gelten. -/
def lage (rechtskraft am : Datum) : Lage :=
  if Datum.lt am rechtskraft then .nochNichtRechtskraeftig
  else if Datum.le am (rechtskraft.plusJahre 2) then .zulaessig
  else .erloschen

/-- Befund: Am Tag der Rechtskraft ist die Entfernung zulässig, einen Tag davor nicht; am Tag zwei Jahre danach noch, am
    Tag danach nicht mehr. -/
theorem erlischt_grenze :
    lage ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = .nochNichtRechtskraeftig ∧ lage ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .zulaessig ∧
    lage ⟨2026, 3, 10⟩ ⟨2028, 3, 10⟩ = .zulaessig ∧ lage ⟨2026, 3, 10⟩ ⟨2028, 3, 11⟩ = .erloschen := by
  decide

/-- § 4 Abs 3 Satz 2: Die Anzeige muss mindestens 2 Wochen (14 Tage) vor der Durchführung beim Magistrat sein. -/
def anzeigeRechtzeitig (anzeige durchfuehrung : Datum) : Bool := Datum.le (anzeige.plusTage 14) durchfuehrung

/-- Befund: Am 14. Tag vor der Entfernung ist die Anzeige rechtzeitig, am 13. nicht. -/
theorem anzeige_grenze :
    anzeigeRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 5, 15⟩ = true ∧ anzeigeRechtzeitig ⟨2026, 5, 2⟩ ⟨2026, 5, 15⟩ = false := by
  decide

/-- § 7 Abs 3 (Lesart zu den Tagen siehe Dateikopf): Stand der Ersatzpflanzungspflicht am Tag `heute` für eine am `pflanzung`
    durchgeführte Ersatzpflanzung; `anzeichen` sagt, ob sie innerhalb der zehn Jahre Anzeichen von Schädigungen zeigte. -/
inductive Stand where
  /-- Die zehn Jahre laufen noch, bisher ohne Anzeichen von Schädigungen. -/
  | laeuft
  /-- Die Pflicht gilt als erfüllt. -/
  | erfuellt
  /-- Anzeichen von Schädigungen: nochmalige Ersatzpflanzung ist vorzuschreiben. -/
  | nochmaligVorzuschreiben
  deriving DecidableEq, Repr

/-- § 7 Abs 3 nach der Fassung ab 15. 1. 2024 (zehn Jahre); für frühere Pflanzungen siehe `Ersatz.standAm`. -/
def ersatzStand (pflanzung heute : Datum) (anzeichenVorAblauf : Bool) : Stand :=
  if anzeichenVorAblauf then .nochmaligVorzuschreiben
  else if Datum.lt (pflanzung.plusJahre 10) heute then .erfuellt
  else .laeuft

/-- Befund: Am Tag zehn Jahre nach der Pflanzung läuft die Pflicht noch, am Folgetag ist sie erfüllt; ein Anzeichen von
    Schädigung führt zur nochmaligen Vorschreibung. -/
theorem ersatz_erfuellt_grenze :
    ersatzStand ⟨2026, 4, 1⟩ ⟨2036, 4, 1⟩ false = .laeuft ∧ ersatzStand ⟨2026, 4, 1⟩ ⟨2036, 4, 2⟩ false = .erfuellt ∧
    ersatzStand ⟨2026, 4, 1⟩ ⟨2030, 1, 1⟩ true = .nochmaligVorzuschreiben := by
  decide

/-- § 9 Abs 5 Satz 2: Erstattung nach Verzicht spätestens bis zum Ablauf des Kalenderjahres, das auf den Verzicht folgt.
    Das Modell prüft nur die Obergrenze; dass der Antrag nicht vor dem Verzicht liegt, setzt es voraus (Eingabe, nicht geprüft). -/
def erstattungRechtzeitig (verzicht geltendGemacht : Datum) : Bool := decide (geltendGemacht.jahr ≤ verzicht.jahr + 1)

/-- Befund: Bei Verzicht im Jahr 2026 ist der Antrag am 31. 12. 2027 rechtzeitig, am 1. 1. 2028 nicht. -/
theorem erstattung_grenze :
    erstattungRechtzeitig ⟨2026, 3, 15⟩ ⟨2027, 12, 31⟩ = true ∧
    erstattungRechtzeitig ⟨2026, 3, 15⟩ ⟨2028, 1, 1⟩ = false := by
  decide

/-- § 11a (nur für Bewilligungen nach Z 4; das prüft die Funktion nicht; ist noch keine Anzeige eingelangt, ist das Entfernen nicht
    zulässig, das bildet die Funktion nicht ab): Bei einer Bewilligung nach § 4 Abs 1 Z 4 ist das Entfernen erst nach dem Einlangen der Baubeginnsanzeige
    zulässig. Am selben Tag wie das Einlangen ist es `offen` (der Wortlaut „nach dem Einlangen“ nennt keine Uhrzeit, und das
    Modell kennt keine); früher `nein`, später `ja`. -/
def nachBaubeginnsanzeige (anzeige entfernung : Datum) : Wertung :=
  if Datum.lt anzeige entfernung then .ja else if Datum.lt entfernung anzeige then .nein else .offen

/-- Befund: Ein Tag vor der Anzeige `nein`, am selben Tag `offen`, ein Tag danach `ja`. -/
theorem baubeginn_grenze :
    nachBaubeginnsanzeige ⟨2026, 6, 10⟩ ⟨2026, 6, 9⟩ = .nein ∧ nachBaubeginnsanzeige ⟨2026, 6, 10⟩ ⟨2026, 6, 10⟩ = .offen ∧
    nachBaubeginnsanzeige ⟨2026, 6, 10⟩ ⟨2026, 6, 11⟩ = .ja := by
  decide

/-! ## Entschiedene Eingaben (Schnittstelle, Issue #948)

Das sind Aussagen über das Modell, nicht über das Recht. -/

/-- Ist bei allen sechs Gründen des § 4 Abs 1 entschieden, ob sie vorliegen, ändert keine Verfeinerung die Lage
    (`Grundlagen.WertungSchnittstelle.EntschiedenMaximal`). -/
theorem gruende_entschiedenMaximal : Grundlagen.WertungSchnittstelle.EntschiedenMaximal Gruende := by
  refine ⟨fun x => ?_, fun x y hx hxy => ?_⟩
  · exact ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩
  obtain ⟨x0, x1, x2, x3, x4, x5⟩ := x
  obtain ⟨y0, y1, y2, y3, y4, y5⟩ := y
  obtain ⟨d0, d1, d2, d3, d4, d5⟩ := hx
  obtain ⟨h0, h1, h2, h3, h4, h5⟩ := hxy
  obtain rfl : y0 = x0 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d0 h0
  obtain rfl : y1 = x1 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d1 h1
  obtain rfl : y2 = x2 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d2 h2
  obtain rfl : y3 = x3 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d3 h3
  obtain rfl : y4 = x4 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d4 h4
  obtain rfl : y5 = x5 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d5 h5
  rfl

/-- Die Umkehrung dazu: Entschieden ist `Gruende` genau dann, wenn keine Verfeinerung etwas ändert. Damit ist
    `Entschieden` nach beiden Seiten festgelegt. -/
theorem gruende_entschieden_gdw (x : Gruende) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden x ↔ ∀ y, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert x y → y = x := by
  refine ⟨fun h y hy => gruende_entschiedenMaximal.2 x y h hy, fun h => ?_⟩
  have ne : ∀ {w : Wertung}, Grundlagen.WertungSchnittstelle.entscheideWertung w .ja = w → w ≠ .offen := by
    intro w hw ho; subst ho; exact absurd hw (by decide)
  have he := h ⟨(Grundlagen.WertungSchnittstelle.entscheideWertung x.z1 .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.z2 .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.z3 .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.z4 .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.z5 .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.z6 .ja)⟩
    ⟨Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  exact ⟨ne (congrArg Gruende.z1 he), ne (congrArg Gruende.z2 he), ne (congrArg Gruende.z3 he),
    ne (congrArg Gruende.z4 he), ne (congrArg Gruende.z5 he), ne (congrArg Gruende.z6 he)⟩

/-- Sind alle sechs Gründe entschieden, ist auch der Anspruch nach § 4 Abs 1 nicht offen. -/
theorem anspruch_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig anspruch := by
  rintro ⟨a, b, c, d, e, f⟩ ⟨ha, hb, hc, hd, he, hf⟩
  show anspruch ⟨a, b, c, d, e, f⟩ ≠ .offen
  simp only at ha hb hc hd he hf
  revert ha hb hc hd he hf
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- Nicht-Leerheit: Sechs entschiedene Gründe. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (⟨.nein, .nein, .ja, .nein, .nein, .nein⟩ : Gruende) :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Anwendung: An entschiedenen Daten ändert keine Verfeinerung etwas. -/
example (y : Gruende) (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert
    (⟨.nein, .nein, .ja, .nein, .nein, .nein⟩ : Gruende) y) :
    y = (⟨.nein, .nein, .ja, .nein, .nein, .nein⟩ : Gruende) :=
  (gruende_entschieden_gdw _).1 ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩ y h

/-- Anwendung: Für entschiedene Daten ist das Ergebnis entschieden. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (anspruch
    (⟨.nein, .nein, .ja, .nein, .nein, .nein⟩ : Gruende)) :=
  anspruch_vollstaendig _ ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

end AustrianLawLean.WrBaumSchG.Bewilligung
