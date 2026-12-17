*Sent by Amos Glenn by email on 2026-11-30, to Dr. Goel and Dr. Thajchayapong, the authors of the Journal of Learning Engineering paper. Kept as sent: the text below is not edited. What the replies settle about A4L is recorded in [plan.md](plan.md), M0.*

*Note (2026-12-17): the replies themselves are not kept here, since this repository is public. What they settle is recorded as facts about A4L, and only with the A4L team's agreement.*

---

Subject: A4L and design data: a few questions about joining the two

Dear Dr. Goel and Dr. Thajchayapong,

I enjoyed "On Why Learning Engineering Needs Data Architecture" in the first issue of the Journal of Learning Engineering. A4L gives the learning engineering loop the architecture that learning data has needed. I work on the design part of that loop.

I recently gave a presentation to the ICICLE Design SIG about a project I'm building called Armature (https://github.com/mossglenn/armature). Armature is open infrastructure that records the instructional design process itself as a versioned graph: objectives, the activities and assessments that serve them, why each is there, and every change to them as a commit. Your paper says A4L "supports evidence-based instructional design and continuous improvement". Armature models those designs the evidence is about, so a finding can be tied to the specific, versioned part of the instructional design it concerns.

I'm planning a small bridge between the two (https://github.com/mossglenn/armature-a4l). The goal is to map the learning objectives, activities, and modules of a named design version in Armature to the identifiers A4L already holds (LTI resource links, LMS items, Caliper object IDs). Armature users would be able to bring A4L's analytics into their design decisions; A4L users could leverage design data in their analyses. An A4L analysis could, for example, group Jill Watson's questions by objective or compare cohorts across design changes. The bridge sends A4L nothing about learners (Armature holds no learner data), and only aggregate results would come back, for groups of ten or more learners or A4L's own threshold, if stricter.

The mapping comes first because it asks nothing of A4L. Two further steps could be possible at some point: A4L's metadata enrichment could attach objectives to events at ingestion, if your team wanted that, and tools built on Armature could carry them in their own Caliper events from the start.

Before building more, I'd like to check four things against A4L as it actually runs:

1. The bridge would give A4L a manifest containing a table mapping A4L identifiers to Armature identifiers. Could this manifest be loaded as a dataset that an analysis payload merges on?
2. Can analysis results leave A4L, as an export of the results tables or otherwise, for a course that agrees to it?
3. If a tool built on Armature writes its objectives into a Caliper event's learningObjectives or extensions, does A4L's validation keep them?
4. Is the payload schema, or any of A4L's code, published?

Would a short call, or a reply to any of these, be possible? I'd be glad to walk through the plan, if that's helpful.

With thanks,
Amos Glenn
