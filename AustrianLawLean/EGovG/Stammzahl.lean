import AustrianLawLean.NISG.Einstufung

/-!
# E-GovG: Stammzahl, bereichsspezifisches Personenkennzeichen und Strafe bei unzulässiger Verarbeitung (§§ 6, 9, 13, 14, 22 E-GovG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. E-Government-Gesetz (E-GovG, BGBl. I Nr. 10/2004, zuletzt geändert durch BGBl. I Nr. 117/2024,
Gesetzesnummer 20003230): § 6 (`NOR40246988`), § 9 (`NOR40211849`), § 13 (`NOR40203361`), § 14 (`NOR40229662`), § 22 (`NOR40203369`). Eine Abfrage der
Paragraphenliste mit den Fassungsdaten 2. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 6 Abs 2 E-GovG (Satz 1 und 2):** „Für natürliche Personen, die im Zentralen Melderegister eingetragen sind, wird die Stammzahl durch eine mit starker Verschlüsselung gesicherte Ableitung aus ihrer
  ZMR-Zahl (§ 16 Abs. 1 des Meldegesetzes 1991 – MeldeG, BGBl. Nr. 9/1992) gebildet. Für alle anderen natürlichen Personen ist ihre Ordnungsnummer im Ergänzungsregister (Abs. 4) für die Ableitung der
  Stammzahl heranzuziehen.“
* **§ 6 Abs 3 E-GovG (Einleitung, Z 1, Z 2, Z 3, Z 6):** „Unbeschadet des Vorhandenseins einer Stammzahl gemäß Abs. 2 ist als Stammzahl für Betroffene 1. die im Firmenbuch, eingetragen sind, die
  Firmenbuchnummer (§ 3 Abs. 1 Z 1 des Firmenbuchgesetzes, BGBl. Nr. 10/1991), 2. die im Zentralen Vereinsregister eingetragen sind, die Vereinsregisterzahl (§ 18 Abs. 2 des Vereinsgesetzes 2002,
  BGBl. I Nr. 66/2002), 3. die ein Unternehmen im Sinne des § 3 Z 20 des Bundesstatistikgesetz 2000, BGBl. I Nr. 163/1999, sind, und a) Einkünfte gemäß des § 2 Abs. 3 Z 1 bis 3 und 6 des
  Einkommensteuergesetzes 1988 – EStG 1988, BGBl. Nr. 400/1988, erzielen, b) keine Gebietskörperschaften oder andere Körperschaften oder Anstalten des öffentlichen Rechts sind sowie c) nicht im
  Firmenbuch oder im Zentralen Vereinsregister eingetragen sind, die für sie vergebene Global Location Number (GLN), […] 6. die im Ergänzungsregister für sonstige Betroffene (Abs. 4) eingetragen sind,
  die im Ergänzungsregister vergebene Ordnungsnummer zu verwenden.“
* **§ 6 Abs 3a letzter Satz E-GovG:** „Wenn es sich bei einem Betroffenen iSd Abs. 3 Z 1 oder 3 bis 6 um eine natürliche Person handelt, ist die Firmenbuchnummer, GLN oder Ordnungsnummer nur soweit zu
  verwenden als seine Identität als in das Firmenbuch eingetragener Einzelunternehmer, Unternehmen gemäß des § 3 Z 20 Bundesstatistikgesetz 2000, land- und forstwirtschaftlicher Betrieb, die Identität dieser
  natürlichen Person in Bezug auf ein begonnenes elektronisches Verfahren zur Gründung eines Unternehmens im Sinne des § 3 Z 20 Bundesstatistikgesetz 2000 oder seine Eigenschaft als sonstiger Betroffener
  betroffen ist.“
* **§ 9 Abs 1 Satz 1 und 2 E-GovG:** „Das bPK wird durch eine Ableitung aus der Stammzahl der betroffenen natürlichen Person gebildet. Die Identifikationsfunktion dieser Ableitung ist auf jenen staatlichen
  Tätigkeitsbereich beschränkt, dem die Datenverarbeitung zuzurechnen ist, in der das bPK verarbeitet werden soll.“
* **§ 13 Abs 3 E-GovG:** „bPK dürfen unverschlüsselt in einer Datenverarbeitung nur dann gespeichert werden, wenn zur Bildung des bPK die Kennung jenes Bereichs verwendet wurde, der die Datenverarbeitung in
  Übereinstimmung mit der gemäß § 9 Abs. 2 erlassenen Verordnung zuzurechnen ist.“
* **§ 14 Abs 2 E-GovG:** „Verantwortliche des privaten Bereichs dürfen nur solche bPK speichern und benützen, die mit Hilfe ihrer eigenen Stammzahl oder ihrem eigenen bPK als Bereichskennung gebildet wurden.“
* **§ 22 Abs 1 E-GovG (Einleitung, Z 1 bis 4):** „Sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, begeht eine Verwaltungsübertretung, die von der
  Bezirksverwaltungsbehörde mit Geldstrafe bis zu 20 000 Euro zu ahnden ist, wer 1. sich die Stammzahl einer natürlichen Person oder deren bPK entgegen den Bestimmungen des 2. oder 3. Abschnitts verschafft,
  um sie für die rechtswidrige Ermittlung personenbezogener Daten des Betroffenen einzusetzen, oder 2. ein bPK eines anderen Verantwortlichen des privaten Bereichs unbefugt speichert oder benützt oder
  3. anderen Verantwortlichen des privaten Bereichs die mit der eigenen Stammzahl gebildeten bPK in einer unzulässigen Weise zur Verfügung stellt oder 4. als Verantwortlicher des privaten Bereichs ein bPK
  dazu benützt, um Dritten personenbezogene Daten über einen gemeldeten Wohnsitz des Betroffenen zu verschaffen […]“
* **§ 22 Abs 2 E-GovG:** „Die Strafe des Verfalls von Gegenständen (§§ 10, 17 und 18 VStG), die mit einer Verwaltungsübertretung gemäß Abs. 1 in Zusammenhang stehen, kann ausgesprochen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ro 2025/13/0001, Rechtssatz** (28. 5. 2025, `ECLI:AT:VWGH:2025:RO2025130001.J03`; Normen: BundesstatistikG 2000 § 3 Z 20, E-GovG 2004 § 6 Abs 3, KontRegG 2015 § 2 Abs 1 Z 2): „"Betroffene" iSd KontRegG sind nicht nur
  natürliche Personen, sondern auch "Unternehmer" (vgl. § 2 Abs. 1 Z 2 KontRegG iVm § 6 Abs. 3 E-GovG iVm § 3 Z 20 Bundesstatistikgesetz 2000: neben natürlichen Personen also auch juristische Personen,
  Personengesellschaften, Personengemeinschaften und Personenvereinigungen).“ Die Entscheidung betrifft das Kontenregister; sie dient hier nur zur Auslegung der „Betroffenen“ in § 6 Abs 3.

## Befunde

* **Die Stammzahl folgt einer Reihenfolge (`stammzahlQuelle`):** Wer im Firmenbuch steht, hat die Firmenbuchnummer (Z 1), wer im Vereinsregister steht, die Vereinsregisterzahl (Z 2); erst dann kommen die GLN (Z 3 bis 5) und die Ordnungsnummer des
  Ergänzungsregisters für sonstige Betroffene (Z 6). Natürliche Personen haben die aus der ZMR-Zahl abgeleitete Stammzahl, wenn sie im Melderegister stehen, sonst die aus der Ordnungsnummer im Ergänzungsregister (Abs 2).
* **Ein Einzelunternehmer hat zwei Stammzahlen, je nach Rolle (`einzelunternehmer_privat_zmr`, `einzelunternehmer_als_unternehmer_firmenbuch`):** Die Firmenbuchnummer ist nur zu verwenden, soweit seine Identität als Einzelunternehmer betroffen ist (§ 6 Abs 3a letzter Satz).
* **Ein bPK gilt nur in seinem Bereich (`bpk_nur_im_eigenen_bereich`):** Unverschlüsselt darf es nur gespeichert werden, wenn der Bereich der Bildung der Bereich der Datenverarbeitung ist (§ 13 Abs 3); private Verantwortliche dürfen nur ihr eigenes bPK speichern (§ 14 Abs 2).
* **Die Strafe ist höchstens 20 000 Euro und tritt zurück, wenn andere Vorschriften strenger strafen (`strafe22_subsidiaer`, `strafe22_hoechstbetrag`):** Das Gesetz sagt „bis zu“; die Strafe im Einzelfall folgt dem VStG (nicht modelliert).
* **Z 1 braucht die Absicht der rechtswidrigen Ermittlung (`strafe22_z1_ohne_absicht`):** Wer sich eine Stammzahl nur entgegen den Vorschriften verschafft, ohne sie zur rechtswidrigen Ermittlung einsetzen zu wollen, erfüllt Z 1 nicht.

**Annahmen und Lesarten (Issue-Kandidaten, keine Rechtsprechung):**
* **Die Rangordnung der Z 3 bis 6 ist Lesart:** Das Gesetz nennt die Fälle der Z 4 und 5 nur mit der Bedingung, nicht unter Z 1 bis 3 (Z 4) beziehungsweise Z 1 bis 4 (Z 5) zu fallen; bei Z 6 steht keine solche Bedingung; das Modell prüft Z 6 zuletzt. Die Z 3 braucht alle drei Voraussetzungen (lit a bis c).
* **Einkünfte nach § 2 Abs 3 Z 1 bis 3 und 6 EStG 1988 (Z 3 lit a)** sind als Wahrheitswert eingegeben, nicht berechnet (die Einkunftsarten stehen im EStG).
* **Die Rolle (`inRolleAlsUnternehmer`)** bestimmt, ob bei natürlichen Personen die Quelle des Abs 3 oder die des Abs 2 gilt.

## Nicht modelliert

* Die Ableitung der Stammzahl und des bPK selbst (Verschlüsselung, Hash, § 6 Abs 6, § 9 Abs 3), die Abgrenzung der Tätigkeitsbereiche durch Verordnung (§ 9 Abs 2), die Anforderung verschlüsselter bPK (§ 13 Abs 2), die Zuständigkeiten (Stammzahlenregisterbehörde),
  der Verfall (§ 22 Abs 2) und die Z 5 des § 22 Abs 1 (Amtssignatur), die örtliche Zuständigkeit (Abs 3), die GLN-Vergabe (§ 6 Abs 3a).
* Das Ergänzungsregister (§ 6 Abs 4 und 5, §§ 6a, 6b) und die Anerkennung ausländischer Identifizierungsmittel (§ 6 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EGovG.Stammzahl

open AustrianLawLean.NISG.Einstufung (euro)

/-! ## Stammzahl (§ 6) -/

/-- Quelle der Stammzahl. -/
inductive Quelle where
  /-- Ableitung aus der ZMR-Zahl (Abs 2 Satz 1). -/
  | zmrZahl
  /-- Ableitung aus der Ordnungsnummer im Ergänzungsregister für natürliche Personen (Abs 2 Satz 2). -/
  | ergaenzungsregisterNatuerlich
  /-- Firmenbuchnummer (Abs 3 Z 1). -/
  | firmenbuchnummer
  /-- Vereinsregisterzahl (Abs 3 Z 2). -/
  | vereinsregisterzahl
  /-- Global Location Number (Abs 3 Z 3 bis 5). -/
  | gln
  /-- Ordnungsnummer im Ergänzungsregister für sonstige Betroffene (Abs 3 Z 6). -/
  | ergaenzungsregisterSonstige
  /-- Das Gesetz nennt für diesen Betroffenen keine Quelle. -/
  | keine
  deriving DecidableEq, Repr

/-- Merkmale eines Betroffenen, an die § 6 anknüpft. Wahrheitswerte „trifft zu“. Es gibt keine Voreinstellung. -/
structure Betroffener where
  /-- Natürliche Person. -/
  natuerlich : Bool
  /-- Im Zentralen Melderegister eingetragen (Abs 2). -/
  imZmr : Bool
  /-- Im Firmenbuch eingetragen (Abs 3 Z 1). -/
  imFirmenbuch : Bool
  /-- Im Zentralen Vereinsregister eingetragen (Abs 3 Z 2). -/
  imVereinsregister : Bool
  /-- Unternehmen im Sinne des § 3 Z 20 Bundesstatistikgesetz 2000 (Abs 3 Z 3). -/
  unternehmen : Bool
  /-- Erzielt Einkünfte gemäß § 2 Abs 3 Z 1 bis 3 und 6 EStG 1988 (Abs 3 Z 3 lit a). -/
  einkuenfteNachEstg : Bool
  /-- Gebietskörperschaft oder andere Körperschaft oder Anstalt des öffentlichen Rechts (Abs 3 Z 3 lit b). -/
  koerperschaftOeffentlichenRechts : Bool
  /-- Land- und forstwirtschaftlicher Betrieb nach dem LFBIS-Gesetz (Abs 3 Z 4). -/
  lfbisBetrieb : Bool
  /-- Hat die Gründung eines Unternehmens über ein elektronisches Verfahren begonnen (Abs 3 Z 5). -/
  gruendungBegonnen : Bool
  /-- Im Ergänzungsregister für sonstige Betroffene eingetragen (Abs 3 Z 6). -/
  imErgaenzungsregisterSonstige : Bool
  /-- Es geht um die Identität in der Rolle als Einzelunternehmer, Unternehmen, Betrieb oder sonstiger Betroffener (Abs 3a letzter Satz); für Nichtnatürliche ohne Bedeutung. -/
  inRolleAlsUnternehmer : Bool
  deriving Repr

/-- Z 3: Alle drei Voraussetzungen (lit a bis c). -/
def z3 (b : Betroffener) : Bool :=
  b.unternehmen && b.einkuenfteNachEstg && !b.koerperschaftOeffentlichenRechts && !b.imFirmenbuch && !b.imVereinsregister

/-- Die Quelle nach Abs 3 (ohne Abs 2), in der Reihenfolge der Ziffern. -/
def quelleAbs3 (b : Betroffener) : Option Quelle :=
  if b.imFirmenbuch then some .firmenbuchnummer
  else if b.imVereinsregister then some .vereinsregisterzahl
  else if z3 b then some .gln
  else if b.lfbisBetrieb then some .gln
  else if b.gruendungBegonnen then some .gln
  else if b.imErgaenzungsregisterSonstige then some .ergaenzungsregisterSonstige
  else none

/-- § 6 Abs 2 und 3: Quelle der Stammzahl. Gibt es eine Quelle nach Abs 3, geht sie vor (für natürliche Personen nur in der Rolle nach Abs 3a letzter Satz); sonst gilt für natürliche Personen Abs 2,
    für alle anderen gibt das Gesetz keine Quelle. -/
def stammzahlQuelle (b : Betroffener) : Quelle :=
  match quelleAbs3 b with
  | some q => if b.natuerlich && !b.inRolleAlsUnternehmer then (if b.imZmr then .zmrZahl else .ergaenzungsregisterNatuerlich) else q
  | none => if b.natuerlich then (if b.imZmr then .zmrZahl else .ergaenzungsregisterNatuerlich) else .keine

/-- Ein Einzelunternehmer (natürliche Person im ZMR und im Firmenbuch): als Privatperson aus der ZMR-Zahl. -/
theorem einzelunternehmer_privat_zmr :
    stammzahlQuelle ⟨true, true, true, false, false, false, false, false, false, false, false⟩ = .zmrZahl := by
  decide

/-- Derselbe Einzelunternehmer in der Rolle als Unternehmer: Firmenbuchnummer. -/
theorem einzelunternehmer_als_unternehmer_firmenbuch :
    stammzahlQuelle ⟨true, true, true, false, false, false, false, false, false, false, true⟩ = .firmenbuchnummer := by
  decide

/-- Eine im Firmenbuch eingetragene GmbH (nicht natürlich): Firmenbuchnummer, auch wenn sie zugleich im Vereinsregister stünde. -/
theorem firmenbuch_vor_vereinsregister :
    stammzahlQuelle ⟨false, false, true, true, true, true, false, false, false, false, false⟩ = .firmenbuchnummer := by
  decide

/-- Ein Verein im Vereinsregister: Vereinsregisterzahl. -/
theorem verein_vereinsregisterzahl :
    stammzahlQuelle ⟨false, false, false, true, false, false, false, false, false, false, false⟩ = .vereinsregisterzahl := by
  decide

/-- Eine nicht natürliche Person ohne jede Eintragung hat keine Quelle (kein Raten). -/
theorem juristische_ohne_eintragung_keine_quelle :
    stammzahlQuelle ⟨false, false, false, false, false, false, false, false, false, false, false⟩ = .keine := by
  decide

/-- Eine natürliche Person im Melderegister, die nirgends sonst steht: Ableitung aus der ZMR-Zahl (Abs 2 Satz 1, ausgewiesen). -/
theorem natuerliche_person_zmr (b : Betroffener) (hn : b.natuerlich = true) (hz : b.imZmr = true) (hq : quelleAbs3 b = none) :
    stammzahlQuelle b = .zmrZahl := by
  simp [stammzahlQuelle, hq, hn, hz]

/-! ## bPK (§§ 9, 13, 14) -/

/-- Bereichskennung, aus der ein bPK gebildet wurde: ein staatlicher Tätigkeitsbereich (§ 9 Abs 1, Nummer nach der Verordnung) oder ein Verantwortlicher des privaten Bereichs (§ 14 Abs 1, Nummer seiner Stammzahl). -/
inductive Bereich where
  /-- Staatlicher Tätigkeitsbereich. -/
  | staatlich (n : Nat)
  /-- Verantwortlicher des privaten Bereichs. -/
  | privat (n : Nat)
  deriving DecidableEq, Repr

/-- § 13 Abs 3 und § 14 Abs 2: Ein bPK darf unverschlüsselt in einer Datenverarbeitung nur gespeichert werden, wenn der Bereich seiner Bildung der Bereich der Datenverarbeitung (bzw. beim privaten Bereich der eigene
    Verantwortliche) ist. -/
def bpkSpeicherungZulaessig (gebildetFuer datenverarbeitungVon : Bereich) : Bool := gebildetFuer == datenverarbeitungVon

/-- Ein bPK gilt nur in seinem Bereich: Das bPK aus dem Bereich 1 darf in einer Datenverarbeitung des Bereichs 2 nicht gespeichert werden. -/
theorem bpk_nur_im_eigenen_bereich :
    bpkSpeicherungZulaessig (.staatlich 1) (.staatlich 1) = true ∧ bpkSpeicherungZulaessig (.staatlich 1) (.staatlich 2) = false := by
  decide

/-- Ein privater Verantwortlicher darf das bPK eines anderen privaten Verantwortlichen nicht speichern (§ 14 Abs 2) (ausgewiesen: entfaltet nur die Definition). -/
theorem fremdes_privates_bpk_unzulaessig (a b : Nat) (h : a ≠ b) :
    bpkSpeicherungZulaessig (.privat a) (.privat b) = false := by
  simp [bpkSpeicherungZulaessig, h]

/-! ## Strafe (§ 22) -/

/-- Die Tatbestände des § 22 Abs 1 Z 1 bis 4 (Z 5, Amtssignatur, ist nicht modelliert). -/
inductive Tat where
  /-- Z 1: Stammzahl oder bPK entgegen dem 2. oder 3. Abschnitt verschafft, um sie zur rechtswidrigen Ermittlung personenbezogener Daten einzusetzen. -/
  | z1Verschaffen
  /-- Z 2: bPK eines anderen Verantwortlichen des privaten Bereichs unbefugt gespeichert oder benützt. -/
  | z2FremdesBpk
  /-- Z 3: bPK, die mit der eigenen Stammzahl gebildet wurden, anderen privaten Verantwortlichen unzulässig zur Verfügung gestellt. -/
  | z3Weitergabe
  /-- Z 4: Als Verantwortlicher des privaten Bereichs ein bPK benützt, um Dritten Daten über einen gemeldeten Wohnsitz zu verschaffen. -/
  | z4Wohnsitz
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 22. -/
inductive Ausgang where
  /-- Geldstrafe bis zu diesem Betrag in Cent (nicht die Strafe selbst). -/
  | hoechstens (cent : Nat)
  /-- Die Tat ist nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht; § 22 tritt zurück. -/
  | verdraengt
  /-- Ein Tatbestandsmerkmal fehlt (Absicht der rechtswidrigen Ermittlung bei Z 1, Verantwortlicher des privaten Bereichs bei Z 4). -/
  | tatbestandNichtErfuellt
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent: 20 000 Euro. -/
def hoechstbetrag : Nat := euro 20000

/-- § 22 Abs 1: Ausgang. absicht: Ermittlungsabsicht (Z 1); privatVerantwortlicher: Täter ist Verantwortlicher des privaten Bereichs (Z 4); strengereStrafe: andere Verwaltungsstrafbestimmung droht strengere Strafe an. -/
def strafe22 (t : Tat) (absicht privatVerantwortlicher strengereStrafe : Bool) : Ausgang :=
  if strengereStrafe then .verdraengt
  else match t with
    | .z1Verschaffen => if absicht then .hoechstens hoechstbetrag else .tatbestandNichtErfuellt
    | .z4Wohnsitz => if privatVerantwortlicher then .hoechstens hoechstbetrag else .tatbestandNichtErfuellt
    | .z2FremdesBpk => .hoechstens hoechstbetrag
    | .z3Weitergabe => .hoechstens hoechstbetrag

/-- Der Höchstbetrag ist 20 000 Euro (2 000 000 Cent). -/
theorem strafe22_hoechstbetrag : strafe22 .z2FremdesBpk false false false = .hoechstens 2000000 := by
  decide

/-- Droht eine andere Bestimmung strengere Strafe an, tritt § 22 zurück (Subsidiarität) (ausgewiesen: entfaltet nur die Definition). -/
theorem strafe22_subsidiaer (t : Tat) (a p : Bool) : strafe22 t a p true = .verdraengt := by
  simp [strafe22]

/-- Z 1 ohne Ermittlungsabsicht ist nicht erfüllt (ausgewiesen: entfaltet nur die Definition). -/
theorem strafe22_z1_ohne_absicht (p s : Bool) (hs : s = false) : strafe22 .z1Verschaffen false p s = .tatbestandNichtErfuellt := by
  simp [strafe22, hs]

end AustrianLawLean.EGovG.Stammzahl
