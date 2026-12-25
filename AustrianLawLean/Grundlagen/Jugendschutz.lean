import AustrianLawLean.Grundlagen.Uhrzeit

/-!
# Gemeinsame Begriffe für den Jugendschutz

Alle neun österreichischen Bundesländer regeln Jugendschutz in einem eigenen Landesgesetz. Für den
Vergleich zwischen den Ländern (Ausgehzeiten, Alkohol, Tabak) bündelt diese Datei die gemeinsamen
Grundtypen: `Ort`, `Stoff`, `Handlung`, `Begleitung` und `Aufenthalt`.

Ob ein Ort für ein konkretes Verbot zählt, welche Personen als Begleit- oder Aufsichtsperson gelten
und welche Altersgrenzen gelten, entscheidet jedes Landesgesetz selbst (siehe `WrJSchG`, `BgldJSchG`,
`KJSG`, `NOeJG`, `OoeJSchG`, `SJG`, `StJG`, `TJG`, `VbgKJG` und die Übersicht in `Jugendschutz`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen

/-- Wo etwas geschieht. Die Eigenschaften schließen einander nicht aus: Eine Schule kann zugleich eine
    öffentliche Einrichtung sein. Alles `false` steht etwa für eine Privatwohnung. -/
structure Ort where
  /-- Straßen, Plätze, öffentliche Verkehrsmittel, Gaststätten, Lokale … -/
  allgemeinZugaenglich : Bool
  /-- Öffentliche Einrichtung (im WrJSchG §§ 11, 11a gesondert genannt). -/
  oeffentlicheEinrichtung : Bool
  /-- Öffentliche Veranstaltung. -/
  oeffentlicheVeranstaltung : Bool
  /-- Schule (im WrJSchG § 11 Abs 1 Z 2, § 11a Abs 1 Z 3 gesondert genannt). -/
  schule : Bool
  deriving DecidableEq, Repr

/-- „an allgemein zugänglichen Orten, in öffentlichen Einrichtungen und bei öffentlichen
    Veranstaltungen“. -/
def Ort.oeffentlich (o : Ort) : Bool :=
  o.allgemeinZugaenglich || o.oeffentlicheEinrichtung || o.oeffentlicheVeranstaltung

/-- Eine Privatwohnung: kein öffentlicher Ort. -/
def Ort.privat : Ort := ⟨false, false, false, false⟩

/-- Ein Geschäft, ein Lokal oder die Straße: allgemein zugänglich. -/
def Ort.strasse : Ort := ⟨true, false, false, false⟩

/-- Eine öffentliche Veranstaltung. -/
def Ort.veranstaltung : Ort := ⟨false, false, true, false⟩

/-- Was ein junger Mensch erwirbt, besitzt oder konsumiert. -/
inductive Stoff
  | alkoholfrei
  /-- Alkoholisches Getränk ohne gebrannten Alkohol (Bier, Wein, Sekt …). -/
  | bierWein
  /-- Alkoholisches Getränk, das gebrannten Alkohol enthält (Schnaps, Wodka, Alkopops mit Spirituosen). -/
  | spirituose
  /-- Tabakwaren, E-Zigaretten, Wasserpfeifen und verwandte Erzeugnisse. Nikotinbeutel nennen nicht alle Länder; dafür
      `nikotinbeutelVerboten` der Landesmodule. -/
  | nikotin
  /-- Sonstige Rausch- und Suchtmittel außerhalb des Suchtmittelgesetzes. -/
  | rauschmittel
  deriving DecidableEq, Repr

/-- Handlung eines jungen Menschen in Bezug auf einen Stoff. -/
inductive Handlung
  | erwerben
  | besitzen
  /-- Konsumieren oder „zu sich nehmen“. -/
  | konsumieren
  deriving DecidableEq, Repr

/-- Eine Person, die einen jungen Menschen begleitet (Begleit- oder Aufsichtsperson). -/
structure Begleitung where
  alter : Nat
  /-- Erziehungsberechtigter nach bürgerlichem Recht. -/
  erziehungsberechtigt : Bool
  /-- Von den Erziehungsberechtigten mit der Aufsicht betraut (beruflich, vertraglich oder fallweise). -/
  aufsichtAnvertraut : Bool
  /-- Im Rahmen einer Jugendorganisation mit der Führung junger Menschen betraut. -/
  jugendorganisation : Bool
  deriving DecidableEq, Repr

/-- Ein Aufenthalt eines jungen Menschen an einem Ort zu einer Uhrzeit. -/
structure Aufenthalt where
  alter : Nat
  ort : Ort
  zeit : Uhrzeit
  /-- In Begleitung; `none`: allein. -/
  begleitung : Option Begleitung
  /-- Rechtfertigender, wichtiger oder triftiger Grund (z. B. Heimweg). Parameter; nicht jedes
      Landesgesetz sieht diese Ausnahme vor. -/
  rechtfertigenderGrund : Bool
  /-- Behördliche Beschränkung (Verordnung oder Bescheid) für diese Veranstaltung. Parameter. -/
  behoerdlichBeschraenkt : Bool
  deriving DecidableEq, Repr

end AustrianLawLean.Grundlagen
