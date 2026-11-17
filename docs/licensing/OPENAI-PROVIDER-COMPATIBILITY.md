# OpenAI Provider Compatibility — License and Contract Boundary

**Document ID:** OCS-OPENAI-COMPAT-1.0.0  
**Review date:** 2026-11-16  
**Status:** REVIEWED DRAFT — documentation control; not legal advice, provider approval, or a runtime compliance attestation  
**Related Sovereignty instrument:** SOVEREIGNTY LICENSE 2.2.2  
**Scope:** OpenAI API, ChatGPT consumer and business services, Codex/code-generation features, GPTs, and OpenAI model access through applications or gateways

## 1. Purpose and controlling boundary

This document records how OpenAI's published service terms interact with the Sovereignty ownership, distribution, and royalty framework. It is a provider-compatibility record, not a replacement for the agreement accepted by the relevant OpenAI account holder.

Three distinct legal relationships must not be conflated:

1. **OpenAI ↔ its customer:** governed by the applicable OpenAI Terms of Use, OpenAI Services Agreement, Service Terms, order form, product terms, and Usage Policies.
2. **Sovereignty Licensor ↔ Sovereignty Licensee:** governed by SOVEREIGNTY LICENSE 2.2.2 and any valid, completed, executed commercial schedule or agreement.
3. **Third-party rights holder ↔ user/distributor:** governed by the applicable third-party license, terms, notices, and law.

A Sovereignty license cannot amend OpenAI's terms, grant rights in OpenAI services or models, impose obligations on OpenAI, or bind OpenAI as a non-party. Likewise, OpenAI's assignment of rights in Output to its customer does not establish that the customer owns all underlying material, that Output is unique, or that the Output automatically qualifies as Sovereignty Covered Material.

## 2. Identify the applicable OpenAI agreement first

| OpenAI service path | Primary terms to check | Compliance consequence |
|---|---|---|
| OpenAI API / business or developer service | OpenAI Services Agreement, Service Terms, order form, Usage Policies, API documentation | Business/API terms apply; verify the customer organization and project configuration |
| ChatGPT used by an individual | OpenAI Terms of Use, Service Terms, Usage Policies | Do not import API-specific data handling or business-contract provisions into consumer use |
| ChatGPT Business / Enterprise / other business workspace | Applicable business agreement, order form, Service Terms, Usage Policies | Workspace administration, user consent, content access, and business-specific terms matter |
| Codex or other code-generation feature | Applicable account agreement plus Service Terms §4 | Generated code may be subject to third-party/open-source licenses |
| Publicly shared custom GPT | Service Terms §5 plus applicable agreement and Usage Policies | Sharing triggers express license grants concerning GPT Content; assess proprietary content before publication |
| OpenAI model access through a Sovereignty gateway/router | Applicable API/business terms and Usage Policies effective at the time of access | Distinguish application feature integration from a model-access intermediary enabling third parties to directly access models |

The OpenAI Services Agreement effective 2026-01-01 expressly applies to APIs and specified business/developer services and does not apply to consumer/individual services unless specified. The consumer Terms of Use effective 2026-01-01 govern individual use and separately state that Business Terms govern Enterprise, API, and other business/developer services.

## 3. Input, Output, ownership, and attribution

### 3.1 Business/API services

Under OpenAI Services Agreement §§4.1–4.4, as between the customer and OpenAI and to the extent permitted by law:

- The customer retains ownership rights in Input.
- The customer owns Output, and OpenAI assigns its rights, if any, in that Output to the customer.
- The customer is responsible for having all rights, licenses, and permissions needed to submit Input.
- The customer is responsible for use of Output and evaluating its accuracy and appropriateness.
- Output may not be unique; other customers may receive similar content.

This is an allocation of rights between OpenAI and its customer. It is not a representation that Output is copyrightable, novel, non-infringing, exclusive, or free of third-party material.

### 3.2 Consumer ChatGPT

The consumer Terms of Use also state that, as between the user and OpenAI and to the extent permitted by law, the user retains Input ownership and owns Output, subject to the terms. They also state that Output may not be unique and that Third Party Output is not covered by the assignment. Consumer content-use and data controls are not identical to API controls. Do not assume that the API default no-training treatment applies to consumer ChatGPT content.

### 3.3 Sovereignty classification

For the Sovereignty License:

- Original Sovereignty work may be designated as Covered Material only where the Licensor's ownership or licensing authority is documented and the material is explicitly identified in the ownership manifest.
- OpenAI models, services, APIs, platform code, provider documentation, trademarks, and other OpenAI-owned material are excluded from Sovereignty Covered Materials.
- OpenAI Output is not automatically a Sovereignty Contribution or Covered Material. Review its provenance, human contribution, third-party content, applicable service terms, and rights before inclusion.
- Mixed artifacts must retain component-level provenance. Do not claim exclusive ownership over an entire combined artifact where provider or third-party material is present.
- AI-assisted work must be attributed accurately. A contribution record must distinguish human authorship, modification, integration, review, and automated assistance.

The repository's current ownership manifest remains `UNVERIFIED`, with `authority_verified: false` and no ownership assertions. This document does not change that state.

## 4. Model development and use restrictions

### 4.1 Business/API restriction

OpenAI Services Agreement §3.3(e) prohibits using Output to develop AI models that compete with OpenAI products or services, except for the agreement's defined Permitted Exception. The other §3.3 restrictions include reverse engineering, unauthorized data extraction, transfer or sale of API keys, circumvention of rate limits or usage limits, and bypassing protective measures or safety mitigations.

Do not infer a general distillation, training, or model-substitution permission from the Output ownership clause. Any Permitted Exception must be checked against the exact agreement and its defined scope.

### 4.2 Usage Policy change effective 2026-11-20

As of this review date, OpenAI has published a Usage Policy revision that becomes effective **2026-11-20**. Until that date, the previous policy remains in effect. The announced revision states that OpenAI models or their outputs must not be used to generate, prepare, select, or supply training materials or signals for models intended as alternatives to or substitutes for OpenAI models or services. Its examples include training data, tasks, rubrics, reinforcement-learning environments, labels, scores, rankings, preferences, rewards, corrections, and selecting/filtering/validating training material or trajectories. It applies whether the work is performed directly, for another party, or through an agent, including later reuse of outputs from product use or evaluation for those training purposes.

The same policy expressly allows research, software development, model evaluation, benchmarking, and product development within its boundaries, and recognizes express permissions in applicable agreements, including a defined Services Agreement Permitted Exception.

**Deployment rule:** keep ordinary software development, application integration, product functionality, evaluation, and benchmarking distinct from preparing training or feedback signals for a competing substitute model. Do not use OpenAI outputs for a prohibited model-training or feedback pipeline.

### 4.3 Model-access intermediary approval

The Usage Policy effective 2026-11-20 requires prior OpenAI review and approval if an operator provides a model-access intermediary platform or other service that enables third parties to directly access OpenAI models.

The policy states that this approval requirement does **not** apply solely because an application integrates OpenAI models to power its own features or functionality. Therefore, do not automatically classify every application that calls the OpenAI API as a prohibited or approval-required intermediary. Assess the actual user experience and access path:

- **Application integration:** the application uses the model to provide its own feature or workflow. The policy's intermediary approval requirement is not triggered solely by that integration.
- **Direct model-access intermediary:** third parties are given direct access to OpenAI models through a router, gateway, or similar service. Obtain prior OpenAI review and approval before offering that access once the policy takes effect.

For a multi-provider router, document whether the OpenAI lane powers first-party application functionality or exposes direct model access to third-party customers. Do not rely on product naming alone.

## 5. Data use, retention, and privacy representations

### 5.1 API data use

OpenAI's API data-controls documentation states that API data is not used to train or improve OpenAI models by default unless the customer explicitly opts in. That statement does not mean no data is retained.

### 5.2 Abuse monitoring

The API documentation states that abuse-monitoring logs may contain prompts, responses, and derived metadata and are generally retained for up to thirty days, unless longer retention is required by law or reasonably necessary to protect OpenAI or a third party from harm.

### 5.3 Application state is endpoint-specific

Application-state retention differs by endpoint and feature. The current documentation identifies some endpoints with persistent objects retained until deletion, and describes default Responses API application-state retention of thirty days in applicable configurations. Background mode, audio, files, conversations, vector stores, and other features have their own storage behavior and limitations.

Zero Data Retention (ZDR) and Modified Abuse Monitoring require prior OpenAI approval and remain subject to endpoint, feature, and account limitations. Some endpoints or capabilities may retain application state even where an organization has ZDR. For example, the current documentation describes persistent state for some conversation, file, vector-store, and agent resources, and specific temporary or default storage for Responses API modes.

**Required representation:** do not describe an OpenAI integration as local-only, zero-retention, or universally non-persistent unless the exact organization approval, endpoint eligibility, configuration, and technical evidence establish that claim. Record the service, endpoint, project, `store` setting, feature/mode, retention approval and scope, and any third-party destination.

### 5.4 Consumer services are separate

The consumer Terms of Use and privacy settings govern individual ChatGPT use. Do not reuse API data-retention statements as a representation about consumer ChatGPT. Check the account type, service, current privacy settings, and relevant terms for each use.

## 6. Codex, code generation, and third-party materials

OpenAI Service Terms §4 state that output generated by code-generation features, including Codex, may be subject to third-party licenses, including open-source licenses.

Accordingly, before generated code is designated as Covered Material, redistributed, or commercially exploited:

1. Inspect the generated code for copied or recognizable third-party material.
2. Review dependencies, package metadata, source references, and applicable license notices.
3. Preserve required copyright, license, attribution, source-offer, and patent notices.
4. Exclude or quarantine components whose redistribution rights are unknown or incompatible.
5. Record human modifications, reviewer, provenance, and the final immutable artifact revision.

Repository inclusion, a successful build, or a commit does not relicense third-party code under the Sovereignty License.

## 7. GPT sharing and OpenAI Licensed Materials

### 7.1 Public GPT distribution

OpenAI Service Terms §5 provide that sharing a custom GPT grants OpenAI a nonexclusive, worldwide, irrevocable, royalty-free license to use, test, store, copy, translate, display, modify, distribute, promote, and otherwise make available the GPT and GPT Content. The terms also grant users rights to use GPT Content to the extent it is included in GPT Output.

Do not publish proprietary Sovereignty instructions, source, designs, datasets, confidential material, or other restricted content in a publicly shared GPT unless the rights holder has expressly approved the publication and the grant is acceptable.

### 7.2 OpenAI Licensed Materials

OpenAI Service Terms §10 grant a limited, nonexclusive, non-transferable, non-sublicensable license for certain OpenAI Licensed Materials, subject to the agreement. Those terms restrict modification, redistribution, and sublicensing, except to the extent an open-source license for a component grants additional rights for that component. Treat these materials separately from customer-owned Output and Sovereignty-owned source.

### 7.3 Feedback and publicity

OpenAI Services Agreement §9.3 states that feedback grants OpenAI the right to use and exploit it without restriction or compensation. The consumer Terms of Use contain a similar feedback provision. Avoid submitting confidential commercial terms, proprietary designs, or unreleased intellectual property as product feedback unless that use is intended and authorized.

OpenAI Services Agreement §10 restricts public use of the other party's name, logo, or relationship without prior express written permission. Do not imply OpenAI endorsement or announce a commercial relationship without the required permission.

## 8. Output indemnity and mixed-provider systems

The OpenAI Service Terms updated 2026-11-13 describe API and business-service Output indemnity, but identify exceptions. Among them: known or likely infringement; failure to use relevant citation, filtering, or safety features; lack of rights in Input or fine-tuning files; modification or transformation of Output; use of Output in combination with products or services not provided by or on behalf of OpenAI; trademark claims; and Third Party Offering content.

A multi-provider system that combines OpenAI output with other-provider output, Sovereignty code, or third-party services must not assume OpenAI's Output indemnity covers the combined artifact. Preserve provider-level provenance and assess each provider's terms independently.

## 9. Sovereignty royalty boundary

This section applies SOVEREIGNTY LICENSE 2.2.2; it does not create a new royalty.

1. Royalties may attach only to Covered Materials for which the Licensor has documented ownership or licensing authority and which are identified in the applicable ownership manifest.
2. Commercial exploitation requires the authorization described in License §8 and a completed, valid, executed Commercial Royalty Schedule or separate commercial agreement.
3. The existing repository Schedule A remains unexecuted. No rate, minimum, fee, or implied commercial authorization is created by this document.
4. OpenAI subscriptions, API charges, model/service fees, OpenAI-owned IP, provider materials, and third-party license fees are not Sovereignty-owned Covered Materials merely because they are used in a Sovereignty workflow.
5. OpenAI Output is not automatically royalty-bearing Sovereignty property. A commercial royalty can attach only to specifically identified Sovereignty-owned Covered Materials and only under the executed commercial schedule/agreement.
6. For mixed products, apply the reasonable, documented attribution method required by License §8.6. Do not include unrelated revenue merely because the same organization earns it. If the parties intend to exclude or separately account for provider pass-through costs, state that expressly in the executed Schedule A.
7. No provision here makes OpenAI a party to a Sovereignty royalty agreement, imposes royalties on OpenAI, or grants Sovereignty rights in OpenAI services, models, or other provider property.

## 10. Runtime and evidence boundary

The existing `ContractEnforcer.swift` implementation accepts caller-supplied `PolicyClaim` booleans and applies client-side encryption based on those claims. It does not retrieve, interpret, or validate OpenAI terms; prove OpenAI's actual data retention; establish OpenAI approval for model-intermediary access; inspect output provenance; or establish legal compliance.

Its result must not be represented as an OpenAI compliance attestation. This document is a policy/classification reference, not evidence that the runtime enforces every listed requirement. A future runtime implementation would need versioned policy data, source provenance, endpoint/configuration evidence, explicit status semantics, and independent tests before claiming enforcement.

## 11. Deployment decision table

| Scenario | Disposition |
|---|---|
| OpenAI API integrated to power the application's own features | Permitted under the applicable agreement and policies; verify inputs, security, data handling, and feature terms |
| Third-party users can directly access OpenAI models through a router/gateway | Obtain prior OpenAI review and approval under the Usage Policy effective 2026-11-20 |
| OpenAI output used to train or supply feedback signals for a competing substitute model | Do not proceed unless an applicable express permission authorizes the exact use |
| Software development, product development, evaluation, or benchmarking | May proceed within the applicable agreement and Usage Policy boundaries |
| Codex output included in a redistributed or commercial codebase | Require source, license, dependency, attribution, and security review |
| Proprietary content included in a publicly shared GPT | Do not publish unless the rights holder approves the GPT-content license grant |
| OpenAI Licensed Materials redistributed, modified, or sublicensed | Do not proceed unless the applicable license expressly authorizes the exact action |
| Commercial use of Sovereignty materials | Require verified authority, identified Covered Materials, and executed commercial authorization |
| Provider/third-party ownership or redistribution rights uncertain | Exclude or quarantine; preserve original terms and notices |

## 12. Source register

Official OpenAI sources reviewed on 2026-11-16. Recheck before deployment and whenever the source terms change.

1. [OpenAI Services Agreement](https://openai.com/policies/services-agreement/) — updated 2025-12-01; effective 2026-01-01.
2. [OpenAI Terms of Use](https://openai.com/policies/terms-of-use/) — effective 2026-01-01; consumer/individual services.
3. [OpenAI Service Terms](https://openai.com/policies/service-terms/) — updated 2026-11-13; API, Codex, GPT sharing, Licensed Materials, indemnity.
4. [OpenAI Usage Policies](https://openai.com/policies/usage-policies/) — published revision effective 2026-11-20; prior version remains in effect before that date.
5. [OpenAI Usage Policy update notice](https://help.openai.com/en/articles/12092907-were-updating-our-usage-policies) — confirms the 2026-11-20 effective date.
6. [OpenAI API data controls](https://developers.openai.com/api/docs/guides/your-data) — training use, abuse monitoring, endpoint-specific application-state retention, ZDR/MAM limits.

---

**Disposition:** Provider boundaries documented. No OpenAI contract is accepted, amended, or signed by this document. No OpenAI approval is asserted. No Sovereignty commercial right or royalty rate is created. Ownership and publication states remain those recorded in the existing provenance files. Legal review remains necessary before commercial execution.
