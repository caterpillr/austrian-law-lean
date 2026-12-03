/-!
# Wiener Jugendschutzgesetz 2002: Begriffe und Altersnachweis (§§ 3, 4 WrJSchG 2002)

Fassung: RIS, geltende Fassung am 3. Dezember 2026 (LGBl. Nr. 17/2002 zuletzt geändert durch LGBl.
Nr. 28/2025). § 3: LWI40013965, § 4: LWI40005028.

§ 3: „Im Sinne dieses Gesetzes sind
1. Junge Menschen: Personen, die das 18. Lebensjahr noch nicht vollendet haben.
2. Erziehungsberechtigte: Eltern sowie sonstige Personen und Institutionen, denen im Einzelfall nach
   bürgerlichem Recht das Erziehungsrecht zukommt, sowie Personen, die im Einverständnis mit den
   Erziehungsberechtigten die Erziehung durch längere Zeit oder auf Dauer ausüben.
3. Begleitpersonen: Erziehungsberechtigte oder Personen über 18 Jahre, denen die Aufsicht über junge
   Menschen von den Erziehungsberechtigten fallweise anvertraut oder übertragen wurde, sowie Personen,
   denen im Rahmen einer Jugendorganisation junge Menschen anvertraut worden sind.
4. Allgemein zugängliche Orte: darunter sind insbesondere öffentliche Straßen, Plätze und öffentliche
   Verkehrsmittel (z. B. Straßenbahn) zu verstehen sowie Gaststätten und sonstige Lokale, sofern für
   deren Besuch nach diesem Gesetz nicht spezielle Vorschriften bestehen.
5. Öffentliche Veranstaltungen: Veranstaltungen, die allgemein zugänglich sind und nicht von vornherein
   auf einen in sich geschlossenen und nach außen abgegrenzten Personenkreis beschränkt sind. Nicht als
   öffentliche Veranstaltungen gelten die der Religionsausübung dienenden Handlungen.“

§ 4: „Junge Menschen, die bei einem Verhalten angetroffen werden, das auf Grund dieses Gesetzes nicht
jungen Menschen jeden Alters gestattet ist, haben im Zweifelsfall 1. den mit der Vollziehung dieses
Gesetzes betrauten behördlichen Organen und 2. den Erwachsenen, die sich andernfalls einer Übertretung
nach diesem Gesetz schuldig machen könnten, ihr Alter durch einen Lichtbildausweis nachzuweisen.“

§ 21 Abs 2 ABGB (NOR40192976): „Minderjährige sind Personen, die das achtzehnte Lebensjahr noch nicht
vollendet haben; haben sie das vierzehnte Lebensjahr noch nicht vollendet, so sind sie unmündig.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VwGH Ra 2019/02/0107, 22. Juli 2019, RS 2 (ECLI:AT:VWGH:2019:RA2019020107.L02), wiederholt in
  Ra 2021/02/0060 (ECLI:AT:VWGH:2021:RA2021020060.L01): „Nach § 3 Z 1 Wr JSchG 2002 sind Jugendliche
  (dort als junge Menschen bezeichnet) Personen, die das 18. Lebensjahr noch nicht vollendet haben,
  somit noch nicht volljährig sind (vgl. § 21 ABGB).“ Als Satz: `jung_gleich_minderjaehrig`.

## Befunde

* „Öffentliche Einrichtungen“ und „Schulen“ verwenden §§ 11 und 11a, § 3 definiert sie aber nicht.
  Im Modell sind sie Eigenschaften eines Ortes, die man angeben muss.
* Ob ein Ort „allgemein zugänglich“ ist, sagt Z 4 nur mit „insbesondere“; die Aufzählung ist offen.
  Auch das ist eine Eigenschaft, die man angibt.
* Begleitperson kann nach dem Wortlaut auch jemand unter 18 sein: Erziehungsberechtigte und Personen,
  denen in einer Jugendorganisation junge Menschen anvertraut sind, haben in Z 3 keine Altersgrenze
  (`begleitperson_unter_18`). Nur für die dritte Gruppe gilt „über 18 Jahre“.
* Die Grenze 14 kehrt wieder: unmündig nach § 21 Abs 2 ABGB, Ausgehzeit bis 23 Uhr (§ 8), Aufenthalt
  bei Spielapparaten (§ 9 Abs 3), Strafbarkeit (§ 12 Abs 4 und § 4 Abs 1 VStG). Das Wiener Gesetz
  verweist dafür nirgends auf das ABGB, die Grenzen fallen nur zusammen.
* „Personen über 18 Jahre“ (Z 3, § 12) ist anders formuliert als „das 18. Lebensjahr vollendet“ (Z 1).
  Das Modell liest beides als „mindestens 18 vollendete Lebensjahre“, sodass jede Person entweder ein
  junger Mensch oder über 18 ist.

## Nicht modelliert

* Wer Erziehungsberechtigter ist (Z 2, verweist auf das bürgerliche Recht): eine Eigenschaft, die man
  angibt. Der Ausschluss von Religionsausübung (Z 5) steckt in der Angabe „öffentliche Veranstaltung“.
* Das Lebensalter wird als Zahl vollendeter Lebensjahre angegeben, nicht aus dem Geburtsdatum
  berechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrJSchG

/-- § 3 Z 1: junge Menschen sind unter 18 (Alter in vollendeten Lebensjahren). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 21 Abs 2 ABGB: minderjährig. -/
def minderjaehrig (alter : Nat) : Bool := alter < 18

/-- § 21 Abs 2 ABGB: unmündig (minderjährig und unter 14). -/
def unmuendig (alter : Nat) : Bool := alter < 14

/-- Der Rechtssatz des VwGH (Ra 2019/02/0107, RS 2): junge Menschen im Sinn des § 3 Z 1 sind genau die
    Minderjährigen des § 21 ABGB. -/
theorem jung_gleich_minderjaehrig : jung = minderjaehrig := rfl

/-- Wer unmündig ist, ist auch ein junger Mensch. -/
theorem unmuendig_dann_jung (alter : Nat) (h : unmuendig alter = true) : jung alter = true := by
  simp_all [unmuendig, jung]; omega

/-- Wo etwas geschieht. Die Eigenschaften schließen einander nicht aus: Eine Schule kann zugleich eine
    öffentliche Einrichtung sein. Alles `false` ist etwa eine Privatwohnung. -/
structure Ort where
  /-- § 3 Z 4: Straßen, Plätze, öffentliche Verkehrsmittel, Gaststätten, Lokale … -/
  allgemeinZugaenglich : Bool
  /-- In §§ 11 und 11a verwendet, im Gesetz nicht definiert. -/
  oeffentlicheEinrichtung : Bool
  /-- § 3 Z 5. -/
  oeffentlicheVeranstaltung : Bool
  /-- In § 11 Abs 1 Z 2 und § 11a Abs 1 Z 3 verwendet, im Gesetz nicht definiert. -/
  schule : Bool
  deriving DecidableEq, Repr

/-- „an allgemein zugänglichen Orten, in öffentlichen Einrichtungen und bei öffentlichen
    Veranstaltungen“ (§§ 11, 11a). -/
def Ort.oeffentlich (o : Ort) : Bool :=
  o.allgemeinZugaenglich || o.oeffentlicheEinrichtung || o.oeffentlicheVeranstaltung

/-- Eine Privatwohnung: keiner der Orte, an die das Gesetz anknüpft. -/
def Ort.privat : Ort := ⟨false, false, false, false⟩

/-- Ein Geschäft, ein Lokal oder die Straße: allgemein zugänglich. -/
def Ort.strasse : Ort := ⟨true, false, false, false⟩

/-- Eine Person, die einen jungen Menschen begleitet. -/
structure Begleitung where
  alter : Nat
  /-- § 3 Z 2 (verweist auf das bürgerliche Recht). -/
  erziehungsberechtigt : Bool
  /-- Von den Erziehungsberechtigten fallweise mit der Aufsicht betraut. -/
  aufsichtAnvertraut : Bool
  /-- Im Rahmen einer Jugendorganisation mit jungen Menschen betraut. -/
  jugendorganisation : Bool
  deriving DecidableEq, Repr

/-- § 3 Z 3: Begleitperson. -/
def Begleitung.istBegleitperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && b.aufsichtAnvertraut) || b.jugendorganisation

/-- Jede Person ist entweder ein junger Mensch oder „über 18 Jahre“ (im Sinne des Modells). -/
theorem jung_oder_volljaehrig (alter : Nat) : jung alter = true ∨ 18 ≤ alter := by
  unfold jung; by_cases h : alter < 18 <;> simp [h] <;> omega

/-- Nach dem Wortlaut kann eine Begleitperson selbst unter 18 sein (etwa in einer Jugendorganisation). -/
theorem begleitperson_unter_18 :
    ∃ b : Begleitung, b.istBegleitperson = true ∧ jung b.alter = true :=
  ⟨⟨16, false, false, true⟩, by decide⟩

/-- Eine mit der Aufsicht betraute Person, die weder erziehungsberechtigt noch in einer
    Jugendorganisation tätig ist, ist nur ab 18 Begleitperson. -/
theorem anvertraut_erst_ab_18 (b : Begleitung) (h1 : b.erziehungsberechtigt = false)
    (h2 : b.jugendorganisation = false) (h : b.istBegleitperson = true) : 18 ≤ b.alter := by
  simp_all [Begleitung.istBegleitperson]

/-- § 4: Pflicht, das Alter mit Lichtbildausweis nachzuweisen. `nichtJedemAlterGestattet`: das Verhalten
    ist nach diesem Gesetz nicht jungen Menschen jeden Alters erlaubt; `zweifel`: „im Zweifelsfall“
    (Wertung, daher ein Parameter). -/
def mussAlterNachweisen (alter : Nat) (nichtJedemAlterGestattet zweifel : Bool) : Bool :=
  jung alter && nichtJedemAlterGestattet && zweifel

end AustrianLawLean.WrJSchG
