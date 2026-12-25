import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Vorarlberger Jagdgesetz 1988: Jagdnutzung, Jagdgesellschaft, Verpachtung (§§ 17 bis 20 und 22)

Fassung: RIS, Landesrecht Vorarlberg, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 20000567. Dokumentnummern: § 17
(`LVB40007387`), § 18 (`LVB40007388`), § 19 (`LVB40007389`), § 20 (`LVB40007390`), § 22 (`LVB40007392`), § 70 (`LVB40033052`);
die §§ 17 bis 20 und 22 stehen im RIS in dieser Fassung seit 1. 10. 2008 (LGBl. Nr. 54/2008).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 17 Abs 1:** „Gegenstand der Jagdnutzung muss das ganze Jagdgebiet hinsichtlich aller Wildarten sein.“
* **§ 17 Abs 3 (Sätze 1 und 2):** „Mehrere Personen nach Abs. 2 lit. a und b können als Jagdgesellschaft die jagdliche Nutzung eines
  Jagdgebietes übernehmen. Der Jagdgesellschaft dürfen jedoch nur so viele Personen angehören, dass auf je angefangene 100 ha
  anrechenbarer Fläche des Jagdgebietes (§ 6) höchstens eine Person entfällt.“
* **§ 17 Abs 4:** „Die Behörde hat Personen, die a) den im Abschussplan für eine Wildart festgesetzten Mindestabschuss in den letzten
  fünf Jahren mehr als einmal wesentlich unterschritten haben und nicht nachweisen können, dass der Abschuss nicht möglich war, b) in den
  letzten fünf Jahren mehr als einmal wegen Übertretungen gemäß § 68 Abs. 1 lit. e bis m bestraft worden sind oder c) trotz
  Aufforderung durch die Behörde der Verpflichtung, einen Jagdverwalter oder ein Jagdschutzorgan zu bestellen, nicht nachgekommen
  sind, auf höchstens fünf Jahre von der Jagdnutzung auszuschließen.“
* **§ 19 Abs 1:** „Als Jagdverwalter kann nur bestellt werden, wer die Jagdkarte (§ 24 Abs. 2) besitzt.“
* **§ 20 Abs 2:** „Die Jagdpachtzeit hat für Genossenschaftsjagdgebiete sechs Jagdjahre, für Eigenjagdgebiete sechs oder zwölf
  Jagdjahre zu betragen. Wird das Jagdpachtverhältnis vorzeitig beendet, so darf die Jagd nur auf den Rest der Pachtzeit verpachtet
  werden.“
* **§ 20 Abs 3 (Sätze 1 und 4):** „Der Jagdpachtvertrag muss schriftlich geschlossen werden.“ „Nicht im Jagdpachtvertrag enthaltene
  Vereinbarungen gelten als nicht abgeschlossen.“
* **§ 20 Abs 4:** „Vor der Verpachtung eines Eigenjagdgebietes, dem eine fremde Grundfläche eines anderen Eigentümers im Ausmaß von mehr
  als 10 ha zugeordnet ist, hat der Eigenjagdberechtigte den Eigentümer dieser Grundfläche anzuhören.“
* **§ 20 Abs 5 (Satz 1):** „Der Jagdverfügungsberechtigte ist verpflichtet, den Jagdpachtvertrag frühestens ein Jahr, spätestens einen
  Monat vor dem vorgesehenen Beginn der Pachtzeit der Behörde zur Prüfung vorzulegen.“
* **§ 22 Abs 3:** „Ein wichtiger Grund für die Auflösung des Jagdpachtverhältnisses durch den Jagdverfügungsberechtigten ist jedenfalls
  gegeben, wenn der Jagdpächter den rechtskräftig festgestellten Ersatz für Jagd- oder Wildschäden nicht innerhalb eines Monats nach
  schriftlicher Mahnung leistet oder wenn er vom Abschussplan mehrfach wesentlich abweicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassungen der §§ 17, 20 und 22 gelten im RIS seit 1. Oktober 2008 (§ 70 Abs 3). Für frühere Pachtverträge ist der damalige
Wortlaut nicht gelesen; `pachtzeitZulaessig` gibt vor diesem Tag `none`.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH, Rechtssätze): „JagdG Vlbg 1988 §17“ (ein Treffer, 96/03/0100), „§20“ (vier Treffer, zwei zum
Pachtvertrag: 94/17/0137, 2000/17/0156), „§22“ (keiner).
* **VwGH 96/03/0100** (29. 5. 1996, ECLI:AT:VWGH:1996:1996030100.X01, Verweis auf 92/03/0001): Der Jagdgesellschaft kommt im Rahmen
  der ihr zugewiesenen Rechte und Pflichten Rechtspersönlichkeit »als teilrechtsfähige Person« zu. Das Modell braucht das nicht.
* **VwGH 2000/17/0156** (16. 2. 2004, ECLI:AT:VWGH:2004:2000170156.X01, ebenso VwGH 94/17/0137, ECLI:AT:VWGH:1999:1994170137.X01):
  Nebenabreden, die nach § 20 Abs 3 als nicht abgeschlossen gelten, sind bei der Verwaltung der Abgaben dennoch zu berücksichtigen
  (Formmangel nach § 10 Abs 2 Vlbg AbgVG 1984; die Übertragung auf das heutige Abgabenverfahren ist eine **Analogie**). Das Modell führt das als eigene Funktion `zaehltFuerAbgabe`, die nur den Fall dieser
  Entscheidungen beantwortet (abgabepflichtiger Jagdpächter, der die Abrede gegen sich gelten lässt).

## Befunde

* **Die Jagdgesellschaft ist nach Fläche begrenzt, je angefangene 100 ha eine Person (`vbg_gesellschaft_hoechstzahl`):** 115 ha erlauben zwei
  Gesellschafter, 100 ha nur einen.
* **Zwölf Jagdjahre nur für Eigenjagden (`zwoelf_nur_eigenjagd`).**
* **Die Vorlage hat ein Fenster von elf Monaten (`vbg_vorlage_fenster`):** Fällt der letzte Tag auf einen freien Tag, ist zwischen ihm
  und dem vorangehenden Werktag offen (zurückberechnete Frist, Lesart).

## Nicht modelliert

* § 17 Abs 2 außer den Kategorien (Jagdkarte, Jagdverwalter, Gesellschaft), § 17 Abs 3 Sätze 3 bis 5 (Jagdleiter, Haftung zur
  ungeteilten Hand), § 18 Abs 1 (Anzeige der Selbstnutzung), § 19 Abs 2 und 3.
* § 20 Abs 1 (Arten der Vergabe), Abs 3 Sätze 2 und 3 (Vertragsinhalt), Abs 5 Sätze 2 und 3 (Beanstandung), Abs 6 (Verordnung).
* § 22 Abs 2 und 4 (Ausscheiden eines Mitpächters, Verständigung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 22 Vorarlberger Jagdgesetz: Höchstzahl der Gesellschafter, Ausschluss höchstens fünf Jahre, Pachtzeit sechs oder zwölf Jagdjahre, Vorlage des Pachtvertrags, Erlöschen | `vbg_gesellschaft_hoechstzahl`, `zwoelf_nur_eigenjagd`, `vbg_vorlage_fenster`

namespace AustrianLawLean.VbgJagdG.Pacht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 70 Abs 3: Inkrafttreten der Fassung der §§ 17 bis 22. -/
def giltAb : Datum := ⟨2008, 10, 1⟩

/-- § 17 Abs 3 Satz 2: höchste Zahl der Gesellschafter bei der anrechenbaren Fläche in Quadratmetern (je angefangene 100 ha eine Person). -/
def hoechstzahlGesellschafter (anrechenbar : Nat) : Nat := (anrechenbar + 999999) / 1000000

/-- § 17 Abs 2 und 3: Wer zur Jagdnutzung zugelassen werden kann. -/
inductive Nutzer where
  /-- lit a: natürliche Person mit Jagdkarte. -/
  | person (jagdkarte : Bool)
  /-- lit b: juristische Person oder Personengesellschaft mit Jagdverwalter. -/
  | verband (verwalter : Bool)
  /-- lit c: Jagdgesellschaft mit `mitglieder` Personen bei der Fläche `anrechenbar` (m²). -/
  | gesellschaft (mitglieder anrechenbar : Nat) (alleNachLitAB : Bool)
  /-- lit d: Jagdverfügungsberechtigte, die nicht schon unter lit a bis c fallen, mit Jagdverwalter. -/
  | verfuegungsberechtigte (verwalter : Bool)
  deriving DecidableEq, Repr

/-- § 17 Abs 2 und 3: Die Person darf zugelassen werden (bei der Gesellschaft: alle Mitglieder nach lit a oder b), wenn sie in eine Kategorie fällt und nicht ausgeschlossen ist. -/
def zulassbar (ausgeschlossen : Bool) : Nutzer → Bool
  | .person k => k && !ausgeschlossen
  | .verband v => v && !ausgeschlossen
  | .gesellschaft n a m => m && decide (2 ≤ n) && decide (n ≤ hoechstzahlGesellschafter a) && !ausgeschlossen
  | .verfuegungsberechtigte v => v && !ausgeschlossen

/-- § 17 Abs 4: die Zahlen der letzten fünf Jahre und die Aufforderung der Behörde. -/
structure Ausschlusslage where
  /-- lit a: wesentliche Unterschreitungen des Mindestabschusses, für die nicht nachgewiesen ist, dass der Abschuss unmöglich war. -/
  unterschreitungen : Nat
  /-- lit b: Bestrafungen wegen Übertretungen nach § 68 Abs 1 lit e bis m. -/
  bestrafungen : Nat
  /-- lit c: Aufforderung zur Bestellung eines Jagdverwalters oder Jagdschutzorgans nicht befolgt. -/
  aufforderungMissachtet : Bool
  deriving DecidableEq, Repr

/-- § 17 Abs 4: Die Behörde hat auszuschließen („mehr als einmal“). -/
def auszuschliessen (l : Ausschlusslage) : Bool :=
  decide (1 < l.unterschreitungen) || decide (1 < l.bestrafungen) || l.aufforderungMissachtet

/-- § 17 Abs 4: Die Dauer des Ausschlusses darf höchstens fünf Jahre betragen (in Monaten; eine Untergrenze nennt das Gesetz nicht). -/
def ausschlussdauerZulaessig (monate : Nat) : Bool := decide (0 < monate) && decide (monate ≤ 60)

/-- Art des Jagdgebiets für die Pachtzeit (§ 20 Abs 2). -/
inductive Gebietsart where
  | genossenschaft
  | eigenjagd
  deriving DecidableEq, Repr

/-- § 20 Abs 2 Satz 1: Pachtzeit in Jagdjahren für einen neuen Vertrag ab dem 1. Oktober 2008; `none` davor. -/
def pachtzeitZulaessig (am : Datum) (art : Gebietsart) (jagdjahre : Nat) : Option Bool :=
  if Datum.lt am giltAb then none
  else some (match art with
    | .genossenschaft => decide (jagdjahre = 6)
    | .eigenjagd => decide (jagdjahre = 6) || decide (jagdjahre = 12))

/-- § 20 Abs 2 Satz 2: Nach vorzeitiger Beendigung darf nur auf den Rest der Pachtzeit verpachtet werden (Jagdjahre). Mehr ist
    unzulässig, genau der Rest zulässig; ob auch kürzer, ist eine offene Lesart. Für diesen Fall gilt `pachtzeitZulaessig` nicht. -/
def nachverpachtungZulaessig (rest jagdjahre : Nat) : Wertung :=
  if jagdjahre = 0 || rest < jagdjahre then nein else if jagdjahre = rest then ja else offen

/-- § 20 Abs 4: Anzuhören ist der Eigentümer, wenn mehr als 10 ha seiner Grundfläche zugeordnet sind (Quadratmeter). -/
def anhoerungNoetig (fremdflaeche : Nat) : Bool := decide (100000 < fremdflaeche)

/-- § 20 Abs 5 Satz 1: Ist der Vertrag rechtzeitig vorgelegt? Frühestens ein Jahr und spätestens einen Monat vor dem Beginn; das späteste
    Ende rechnet zurück (Feiertagskalender des ARG, Anbringen an eine Behörde). Feststehend zu früh ist `nein`. -/
def vorlageRechtzeitig (beginn tag : Datum) : Wertung :=
  if Datum.lt beginn giltAb || Datum.lt tag ⟨2000, 1, 1⟩ then offen else
  und (ofBool (!Datum.lt tag (AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck beginn 12)))
    ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen)
      (AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck beginn 1).toTag).rechtzeitig tag.toTag)

/-- § 20 Abs 3 Satz 4: Eine Vereinbarung wirkt zwischen den Parteien, wenn sie im schriftlichen Vertrag steht. -/
def giltZwischenParteien (schriftlich imVertrag : Bool) : Bool := schriftlich && imVertrag

/-- VwGH 94/17/0137 und 2000/17/0156: Für die Abgabe zählt eine nicht im Vertrag stehende Abrede, wenn der abgabepflichtige Pächter sie
    gegen sich gelten lässt; sonst entscheiden diese Entscheidungen nichts (`offen`). -/
def zaehltFuerAbgabe (imVertrag laesstGegenSichGelten : Bool) : Wertung :=
  if imVertrag || laesstGegenSichGelten then ja else offen

/-- § 22 Abs 3: Der jedenfalls wichtige Grund für die Auflösung: rechtskräftig festgestellter Schadenersatz nicht binnen eines Monats
    nach schriftlicher Mahnung geleistet (`nichtBinnenMonat`), oder mehrfach wesentliche Abweichung vom Abschussplan. Daneben sind andere
    wichtige Gründe nicht ausgeschlossen. -/
def jedenfallsWichtigerGrund (festgestellt gemahnt nichtBinnenMonat mehrfachAbweichung : Bool) : Bool :=
  (festgestellt && gemahnt && nichtBinnenMonat) || mehrfachAbweichung

/-- § 22 Abs 1: Gründe des Erlöschens. -/
inductive Ereignis where
  /-- lit a: Tod oder Auflösung des Pächters. -/
  | tod
  /-- lit b: Verlust der Voraussetzungen nach § 17 Abs 2. -/
  | verlustVoraussetzungen
  /-- lit c: Auflösung einvernehmlich. -/
  | einvernehmlich
  /-- lit c: Auflösung aus wichtigem Grund. -/
  | wichtigerGrund
  /-- § 22 Abs 2: ein Mitpächter scheidet aus, die übrigen treten ein. -/
  | mitpaechterScheidetAus
  deriving DecidableEq, Repr

/-- § 22 Abs 1 und 2: Erlischt das Pachtverhältnis? Bei mehreren Pächtern gilt für den Tod oder das Ausscheiden eines von ihnen
    § 22 Abs 2 („so treten die übrigen Mitpächter in seine Rechte und Pflichten ein“): Dann ist `mitpaechterScheidetAus` zu
    wählen; `tod` meint den Tod oder die Auflösung des Pächters ohne Mitpächter. -/
def erlischt : Ereignis → Bool
  | .mitpaechterScheidetAus => false
  | _ => true

/-! ## Sätze -/

/-- § 17 Abs 3: je angefangene 100 ha: 100 ha erlauben eine Person, einen Quadratmeter mehr zwei; 115 ha zwei. -/
theorem vbg_gesellschaft_hoechstzahl :
    hoechstzahlGesellschafter 1000000 = 1 ∧ hoechstzahlGesellschafter 1000001 = 2 ∧ hoechstzahlGesellschafter 1150000 = 2 := by
  decide

/-- § 17 Abs 3: Die Höchstzahl sinkt nie, wenn die Fläche wächst. -/
theorem hoechstzahl_mono (a b : Nat) (h : a ≤ b) : hoechstzahlGesellschafter a ≤ hoechstzahlGesellschafter b := by
  unfold hoechstzahlGesellschafter; omega

example : zulassbar false (.gesellschaft 2 1150000 true) = true ∧ zulassbar false (.gesellschaft 3 1150000 true) = false ∧
    zulassbar true (.gesellschaft 2 1150000 true) = false ∧ zulassbar false (.gesellschaft 1 5000000 true) = false ∧
    zulassbar false (.gesellschaft 2 1150000 false) = false ∧
    zulassbar false (.person true) = true ∧ zulassbar false (.person false) = false ∧
    zulassbar false (.verband false) = false ∧ zulassbar false (.verfuegungsberechtigte true) = true := by decide

/-- § 17 Abs 2: Wer ausgeschlossen ist, wird in keiner Kategorie zugelassen. -/
theorem ausgeschlossen_nie (n : Nutzer) : zulassbar true n = false := by cases n <;> simp [zulassbar]

/-- § 17 Abs 4: Einmal Unterschreiten und einmal Bestraftwerden reicht nicht, zweimal schon, und die missachtete Aufforderung allein. -/
theorem vbg_ausschluss_grenzen :
    auszuschliessen ⟨1, 1, false⟩ = false ∧ auszuschliessen ⟨2, 0, false⟩ = true ∧ auszuschliessen ⟨0, 2, false⟩ = true ∧
    auszuschliessen ⟨0, 0, true⟩ = true := by decide

example : ausschlussdauerZulaessig 60 = true ∧ ausschlussdauerZulaessig 61 = false ∧ ausschlussdauerZulaessig 0 = false := by decide

/-- § 20 Abs 2: Zwölf Jagdjahre kann nur eine Eigenjagd verpachtet werden. -/
theorem zwoelf_nur_eigenjagd (am : Datum) (h : Datum.lt am giltAb = false) :
    pachtzeitZulaessig am .eigenjagd 12 = some true ∧ pachtzeitZulaessig am .genossenschaft 12 = some false := by
  simp [pachtzeitZulaessig, h]

/-- § 20 Abs 2: am 30. September 2008 weiß das Modell nichts, am 1. Oktober 2008 sind sechs Jagdjahre zulässig, sieben nicht. -/
theorem pachtzeit_grenzen :
    pachtzeitZulaessig ⟨2008, 9, 30⟩ .genossenschaft 6 = none ∧ pachtzeitZulaessig ⟨2008, 10, 1⟩ .genossenschaft 6 = some true ∧
    pachtzeitZulaessig ⟨2027, 4, 1⟩ .eigenjagd 7 = some false := by decide

example : nachverpachtungZulaessig 4 4 = ja ∧ nachverpachtungZulaessig 4 6 = nein ∧ nachverpachtungZulaessig 4 2 = offen := by decide

/-- § 20 Abs 4: genau 10 ha reichen nicht („mehr als“). -/
theorem vbg_anhoerung_grenze : anhoerungNoetig 100000 = false ∧ anhoerungNoetig 100001 = true := by decide

/-- § 20 Abs 5: Beginn 1. April 2027: Vorlage vom 1. April 2026 bis 1. März 2027 (Montag) ist rechtzeitig, am Tag davor oder danach
    nicht. Beginn 1. April 2026: der späteste Tag ist Sonntag, der 1. März 2026; bis Freitag, 27. Februar, ja, am Sonntag offen. -/
theorem vbg_vorlage_fenster :
    vorlageRechtzeitig ⟨2027, 4, 1⟩ ⟨2026, 3, 31⟩ = nein ∧ vorlageRechtzeitig ⟨2027, 4, 1⟩ ⟨2026, 4, 1⟩ = ja ∧
    vorlageRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ = ja ∧ vorlageRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ = nein ∧
    vorlageRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 2, 27⟩ = ja ∧ vorlageRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 3, 1⟩ = offen ∧
    vorlageRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 3, 2⟩ = nein := by
  decide +kernel

/-- § 20 Abs 3 mit VwGH 2000/17/0156: Die Abrede außerhalb des Vertrags wirkt nicht zwischen den Parteien, zählt aber für die Abgabe,
    wenn der Pächter sie gegen sich gelten lässt. -/
theorem nebenabrede_abgabe :
    giltZwischenParteien true false = false ∧ zaehltFuerAbgabe false true = ja ∧ zaehltFuerAbgabe false false = offen := by decide

/-- § 22 Abs 3: ohne Mahnung genügt die Nichtzahlung nicht. -/
theorem ohne_mahnung_kein_jedenfalls (f n : Bool) : jedenfallsWichtigerGrund f false n false = false := by
  cases f <;> cases n <;> rfl

example : jedenfallsWichtigerGrund true true true false = true ∧ jedenfallsWichtigerGrund false false false true = true := by decide

/-- § 22 Abs 2: Scheidet nur ein Mitpächter aus, erlischt die Pacht nicht. -/
theorem mitpaechter_erlischt_nicht : erlischt .mitpaechterScheidetAus = false ∧ erlischt .tod = true := by decide

end AustrianLawLean.VbgJagdG.Pacht
