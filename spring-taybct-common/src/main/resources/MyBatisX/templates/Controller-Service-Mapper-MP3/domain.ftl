package ${domain.packageName};

import cn.afterturn.easypoi.excel.annotation.Excel;
import cn.afterturn.easypoi.excel.annotation.ExcelTarget;
import cn.afterturn.easypoi.entity.PoiBaseConstants;
import jakarta.validation.constraints.NotBlank;
import io.github.taybct.tool.core.constant.DateConstants;
import jakarta.validation.constraints.Size;
import jakarta.validation.constraints.NotNull;
<#-- ===== 规则判定：基础字段与实体父类（规则 7/8/9） ===== -->
<#assign allColumns = []>
<#list tableClass.pkFields as f><#assign allColumns = allColumns + [f.columnName]></#list>
<#list tableClass.baseBlobFields as f><#assign allColumns = allColumns + [f.columnName]></#list>
<#assign auditComplete = allColumns?seq_contains("id") && allColumns?seq_contains("create_user") && allColumns?seq_contains("create_time") && allColumns?seq_contains("update_user") && allColumns?seq_contains("update_time")>
<#assign hasDeleteLogic = auditComplete && allColumns?seq_contains("is_deleted")>
<#assign hasUniqueDelete = hasDeleteLogic && allColumns?seq_contains("unique_key")>
<#assign entityBaseClass = "">
<#if hasUniqueDelete>
    <#assign entityBaseClass = "UniqueDeleteLogic">
<#elseif hasDeleteLogic>
    <#assign entityBaseClass = "DeleteLogicEntity">
<#elseif auditComplete>
    <#assign entityBaseClass = "BaseEntity">
</#if>
<#assign excludeBaseColumns = ["id", "create_user", "create_time", "update_user", "update_time", "is_deleted", "unique_key"]>
<#assign domainPkFields = tableClass.pkFields>
<#assign domainBaseBlobFields = tableClass.baseBlobFields>
<#if entityBaseClass != "">
    <#assign domainPkFields = []>
    <#list tableClass.pkFields as field>
        <#if !excludeBaseColumns?seq_contains(field.columnName)>
            <#assign domainPkFields = domainPkFields + [field]>
        </#if>
    </#list>
    <#assign domainBaseBlobFields = []>
    <#list tableClass.baseBlobFields as field>
        <#if !excludeBaseColumns?seq_contains(field.columnName)>
            <#assign domainBaseBlobFields = domainBaseBlobFields + [field]>
        </#if>
    </#list>
<#else>
import java.io.Serializable;
</#if>
<#list tableClass.importList as fieldType>${"\n"}import ${fieldType};</#list>
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import org.hibernate.validator.constraints.Length;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import com.fasterxml.jackson.databind.ser.std.ToStringSerializer;
import org.springframework.format.annotation.DateTimeFormat;
import lombok.*;
import lombok.experimental.Accessors;
import java.io.Serial;
<#if entityBaseClass != "">
import io.github.taybct.tool.core.bean.${entityBaseClass};
</#if>
<#assign hasObjectField = false>
<#list domainPkFields as field><#if field.shortTypeName == "Object"><#assign hasObjectField = true></#if></#list>
<#list domainBaseBlobFields as field><#if field.shortTypeName == "Object"><#assign hasObjectField = true></#if></#list>
<#if hasObjectField>
import io.github.taybct.tool.core.annotation.TableFieldJSON;
</#if>
<#assign hasPkHandler = domainPkFields?size gt 0>
<#assign hasUkHandler = false>
<#assign hasTableFieldDefault = hasPkHandler>
<#list domainBaseBlobFields as field>
    <#if field.columnName == "is_deleted" || field.columnName == "unique_key"><#assign hasTableFieldDefault = true></#if>
    <#if field.columnName == "unique_key"><#assign hasUkHandler = true></#if>
</#list>
<#if hasTableFieldDefault>
import io.github.taybct.tool.core.annotation.TableFieldDefault;
</#if>
<#if hasPkHandler>
import io.github.taybct.tool.core.handle.TableFieldDefaultPKHandler;
</#if>
<#if hasUkHandler>
import io.github.taybct.tool.core.handle.TableFieldDefaultUKHandler;
</#if>

/**
 * <pre>
 * ${tableClass.remark!}
 * TableName: ${tableClass.tableName}
 * </pre>
 *
 * @author ${author!}
 */
@TableName(value = "${tableClass.tableName}")
@Accessors(chain = true)
@Data
@NoArgsConstructor
@AllArgsConstructor
@ToString
<#if entityBaseClass != "">
@EqualsAndHashCode(callSuper = true)
</#if>
@Schema(description = "${tableClass.remark!}")
@ExcelTarget(value = "${tableClass.remark!}")
<#if entityBaseClass != "">
<#assign pkType = "Long">
<#if tableClass.pkFields?size gt 0>
    <#assign pkType = tableClass.pkFields[0].shortTypeName>
</#if>
public class ${tableClass.shortClassName} extends ${entityBaseClass}<${pkType}, ${pkType}> {
<#else>
public class ${tableClass.shortClassName} implements Serializable {
</#if>

    @TableField(exist = false)
    @Serial
    private static final long serialVersionUID = 1L;

    @Excel(name = "序号", width = 10, needMerge = true, mergeVertical = true, format = PoiBaseConstants.IS_ADD_INDEX)
    @TableField(exist = false)
    @Schema(hidden = true)
    private Integer easy_poi_excel_index = 1;

<#list domainPkFields as field>
    /**
     * ${field.remark!}
     */<#if !field.nullable><#if field.jdbcType=="VARCHAR">${"\n    "}@NotBlank(message="[${field.remark!}]不能为空")<#else>${"\n    "}@NotNull(message="[${field.remark!}]不能为空")</#if></#if><#if field.jdbcType=="VARCHAR"&&field.columnLength gt 0>${"\n    "}@Size(max= ${field.columnLength?c},message="[${field.remark!}]长度不能超过${field.columnLength?c}")${"\n    "}@Length(max= ${field.columnLength?c},message="[${field.remark!}]长度不能超过${field.columnLength?c}")</#if>
    @Schema(description = "${field.remark!}")
    @Excel(name = "${field.remark!}", width = 25, needMerge = true, mergeVertical = true)
    @TableId(value = "${field.columnName}")<#if field.jdbcType=="BIGINT">${"\n    "}@JsonSerialize(using = ToStringSerializer.class)</#if>${"\n    "}@TableFieldDefault(handler = TableFieldDefaultPKHandler.class)<#if field.shortTypeName == "Object">${"\n    "}@TableFieldJSON</#if>
    private ${field.shortTypeName} ${field.fieldName};
</#list>

<#list domainBaseBlobFields as field>
    /**
     * ${field.remark!}
     */<#if !field.nullable><#if field.jdbcType=="VARCHAR">${"\n    "}@NotBlank(message="[${field.remark!}]不能为空")<#else>${"\n    "}@NotNull(message="[${field.remark!}]不能为空")</#if></#if><#if field.jdbcType=="VARCHAR"&&field.columnLength gt 0>${"\n    "}@Size(max= ${field.columnLength?c},message="[${field.remark!}]长度不能超过${field.columnLength?c}")${"\n    "}@Length(max= ${field.columnLength?c},message="[${field.remark!}]长度不能超过${field.columnLength?c}")</#if>
    @Schema(description = "${field.remark!}")
    @Excel(name = "${field.remark!}"<#if field.jdbcType=="DATE">, format = DateConstants.format.YYYY_MM_DD, timezone = "GMT+8"</#if><#if field.jdbcType=="TIMESTAMP">, format = DateConstants.format.YYYY_MM_DD_HH_mm_ss, timezone = "GMT+8"</#if>, width = 25, needMerge = true, mergeVertical = true)
    @TableField(value = "${field.columnName}")<#if field.jdbcType=="DATE">${"\n    "}@DateTimeFormat(pattern = DateConstants.format.YYYY_MM_DD)${"\n    "}@JsonFormat(pattern = DateConstants.format.YYYY_MM_DD)</#if><#if field.jdbcType=="TIMESTAMP">${"\n    "}@DateTimeFormat(pattern = DateConstants.format.YYYY_MM_DD_HH_mm_ss)${"\n    "}@JsonFormat(pattern = DateConstants.format.YYYY_MM_DD_HH_mm_ss)</#if><#if field.jdbcType=="BIGINT">${"\n    "}@JsonSerialize(using = ToStringSerializer.class)</#if><#if field.columnName == "is_deleted">${"\n    "}@TableFieldDefault("0")</#if><#if field.columnName == "unique_key">${"\n    "}@TableFieldDefault(handler = TableFieldDefaultUKHandler.class)</#if><#if field.shortTypeName == "Object">${"\n    "}@TableFieldJSON</#if>
    private ${field.shortTypeName} ${field.fieldName};
</#list>

}
